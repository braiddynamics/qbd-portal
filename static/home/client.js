/**
 * Framework-independent browser integration client for the Ask QBD `/api/v1` API.
 *
 * Uses ONLY standard Web APIs (`fetch`, `ReadableStream`, `TextDecoder`, `AbortSignal`).
 * Zero Node-specific imports or runtime dependencies.
 * Default `baseUrl` is `/api/v1` (same-origin Cloudflare Worker proxy or local loopback).
 */
export class AskQbdClientError extends Error {
    code;
    httpStatus;
    retryable;
    requestId;
    retryAfterSeconds;
    constructor(options) {
        super(options.message);
        this.name = 'AskQbdClientError';
        this.code = options.code;
        this.httpStatus = options.httpStatus;
        this.retryable = options.retryable;
        this.requestId = options.requestId;
        this.retryAfterSeconds = options.retryAfterSeconds;
    }
}
/**
 * Parses an SSE byte stream using standard `ReadableStream` + `TextDecoder({ stream: true })`,
 * preserving multi-byte UTF-8 mathematical notation (`ρ*`, `ρ₃*`, `⟨ρ⟩_QSD`, `β₅`) across
 * arbitrary chunk boundaries.
 */
export async function* parseSseStream(body, signal) {
    const reader = body.getReader();
    const decoder = new TextDecoder('utf-8');
    let buffer = '';
    let currentEvent = 'message';
    let dataLines = [];
    const flushFrame = () => {
        if (dataLines.length === 0) {
            currentEvent = 'message';
            return null;
        }
        const frame = {
            event: currentEvent,
            data: dataLines.join('\n'),
        };
        currentEvent = 'message';
        dataLines = [];
        return frame;
    };
    try {
        while (true) {
            if (signal?.aborted) {
                throw new AskQbdClientError({
                    code: 'CANCELLED',
                    message: 'SSE stream aborted by caller.',
                    httpStatus: 499,
                    retryable: false,
                });
            }
            const { done, value } = await reader.read();
            if (done)
                break;
            buffer += decoder.decode(value, { stream: true });
            const lines = buffer.split(/\r?\n/);
            buffer = lines.pop() ?? '';
            for (const line of lines) {
                if (line === '') {
                    const frame = flushFrame();
                    if (frame)
                        yield frame;
                    continue;
                }
                if (line.startsWith(':'))
                    continue; // SSE comment / keep-alive
                const colonIdx = line.indexOf(':');
                const field = colonIdx === -1 ? line : line.slice(0, colonIdx);
                let val = colonIdx === -1 ? '' : line.slice(colonIdx + 1);
                if (val.startsWith(' '))
                    val = val.slice(1);
                if (field === 'event') {
                    currentEvent = val || 'message';
                }
                else if (field === 'data') {
                    dataLines.push(val);
                }
            }
        }
        // Flush any remaining multi-byte UTF-8 bytes and trailing line
        buffer += decoder.decode();
        if (buffer.length > 0) {
            const trailingLines = buffer.split(/\r?\n/);
            for (const line of trailingLines) {
                if (line === '') {
                    const frame = flushFrame();
                    if (frame)
                        yield frame;
                }
                else if (line.startsWith('event:')) {
                    currentEvent = line.slice(6).trim() || 'message';
                }
                else if (line.startsWith('data:')) {
                    dataLines.push(line.slice(5).replace(/^ /, ''));
                }
            }
        }
        const tail = flushFrame();
        if (tail)
            yield tail;
    }
    finally {
        try {
            await reader.cancel();
        }
        catch {
            // ignore cancel errors on already-closed streams
        }
        reader.releaseLock();
    }
}
async function parseErrorResponse(response) {
    const retryAfterRaw = response.headers.get('retry-after');
    const retryAfterHeader = retryAfterRaw ? Number.parseInt(retryAfterRaw, 10) : undefined;
    const fallbackRequestId = response.headers.get('x-request-id') ?? undefined;
    try {
        const json = (await response.json());
        const resolvedRequestId = json.requestId ?? fallbackRequestId;
        if (json?.error) {
            return new AskQbdClientError({
                code: json.error.code ?? 'HTTP_ERROR',
                message: json.error.message ?? `HTTP ${response.status}`,
                httpStatus: json.error.httpStatus ?? response.status,
                retryable: json.error.retryable ?? response.status >= 500,
                ...(resolvedRequestId !== undefined ? { requestId: resolvedRequestId } : {}),
                ...(json.error.retryAfterSeconds !== undefined
                    ? { retryAfterSeconds: json.error.retryAfterSeconds }
                    : retryAfterHeader !== undefined && Number.isFinite(retryAfterHeader)
                        ? { retryAfterSeconds: retryAfterHeader }
                        : {}),
            });
        }
    }
    catch {
        // non-JSON error body
    }
    return new AskQbdClientError({
        code: response.status === 503 ? 'ORIGIN_UNAVAILABLE' : 'HTTP_ERROR',
        message: `Request failed with HTTP ${response.status} ${response.statusText}`,
        httpStatus: response.status,
        retryable: response.status === 429 || response.status >= 500,
        ...(fallbackRequestId ? { requestId: fallbackRequestId } : {}),
        ...(retryAfterHeader !== undefined && Number.isFinite(retryAfterHeader)
            ? { retryAfterSeconds: retryAfterHeader }
            : {}),
    });
}
export class AskQbdClient {
    baseUrl;
    fetchImpl;
    staticHeaders;
    constructor(options = {}) {
        this.baseUrl = (options.baseUrl ?? '/api/v1').replace(/\/+$/, '');
        this.fetchImpl = options.fetchImpl ?? globalThis.fetch.bind(globalThis);
        this.staticHeaders = options.headers ?? {};
    }
    async health(signal) {
        const res = await this.fetchImpl(`${this.baseUrl}/health`, {
            method: 'GET',
            headers: { Accept: 'application/json', ...this.staticHeaders },
            ...(signal ? { signal } : {}),
        });
        if (!res.ok)
            throw await parseErrorResponse(res);
        return (await res.json());
    }
    async search(request, signal) {
        const res = await this.fetchImpl(`${this.baseUrl}/search`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                Accept: 'application/json',
                ...this.staticHeaders,
            },
            body: JSON.stringify(request),
            ...(signal ? { signal } : {}),
        });
        if (!res.ok)
            throw await parseErrorResponse(res);
        return (await res.json());
    }
    async ask(request, signal) {
        const res = await this.fetchImpl(`${this.baseUrl}/ask`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                Accept: 'application/json',
                ...this.staticHeaders,
            },
            body: JSON.stringify({ ...request, stream: false }),
            ...(signal ? { signal } : {}),
        });
        if (!res.ok)
            throw await parseErrorResponse(res);
        return (await res.json());
    }
    /**
     * Streams `/api/v1/ask` over POST `text/event-stream`.
     * Resolves with the authoritative validated `ClientAskResponse` from the single
     * terminal `final` event. Rejects if the stream emits an `error` event, is
     * aborted via `signal`, or ends before receiving a terminal event (`INCOMPLETE_STREAM`).
     */
    async askStream(request, callbacks = {}, signal) {
        const res = await this.fetchImpl(`${this.baseUrl}/ask`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                Accept: 'text/event-stream',
                ...this.staticHeaders,
            },
            body: JSON.stringify({ ...request, stream: true }),
            ...(signal ? { signal } : {}),
        });
        if (!res.ok) {
            throw await parseErrorResponse(res);
        }
        if (!res.body) {
            throw new AskQbdClientError({
                code: 'INCOMPLETE_STREAM',
                message: 'Streaming response did not include a readable body.',
                httpStatus: 502,
                retryable: true,
            });
        }
        let finalResponse = null;
        let terminalCount = 0;
        for await (const frame of parseSseStream(res.body, signal)) {
            let parsed;
            try {
                parsed = JSON.parse(frame.data);
            }
            catch {
                throw new AskQbdClientError({
                    code: 'MALFORMED_STREAM_EVENT',
                    message: `Failed to parse SSE event payload for "${frame.event}".`,
                    httpStatus: 502,
                    retryable: true,
                });
            }
            const eventType = parsed.type ?? frame.event;
            if (eventType === 'progress') {
                callbacks.onProgress?.(parsed);
            }
            else if (eventType === 'delta') {
                callbacks.onDelta?.(parsed);
            }
            else if (eventType === 'final') {
                terminalCount += 1;
                const ev = parsed;
                finalResponse = ev.response;
                callbacks.onFinal?.(ev);
            }
            else if (eventType === 'error') {
                terminalCount += 1;
                const ev = parsed;
                callbacks.onError?.(ev);
                throw new AskQbdClientError({
                    code: ev.error.code,
                    message: ev.error.message,
                    httpStatus: ev.error.httpStatus,
                    retryable: ev.error.retryable,
                    requestId: ev.requestId,
                    ...(ev.error.retryAfterSeconds !== undefined
                        ? { retryAfterSeconds: ev.error.retryAfterSeconds }
                        : {}),
                });
            }
        }
        if (!finalResponse || terminalCount !== 1) {
            throw new AskQbdClientError({
                code: 'INCOMPLETE_STREAM',
                message: 'SSE stream ended before receiving a terminal final or error event.',
                httpStatus: 502,
                retryable: true,
            });
        }
        return finalResponse;
    }
    async submitFeedback(requestId, helpful, signal) {
        const res = await this.fetchImpl(`${this.baseUrl}/feedback`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                Accept: 'application/json',
                ...this.staticHeaders,
            },
            body: JSON.stringify({ requestId, helpful }),
            ...(signal ? { signal } : {}),
        });
        if (!res.ok)
            throw await parseErrorResponse(res);
        return (await res.json());
    }
}
