import {askIdentity} from './ask-identity.mjs';
// Conservative subset of AI Studio available regions. Unpaid service excludes EEA, UK and Switzerland.
// https://ai.google.dev/gemini-api/terms
const regions = new Set(('AL DZ AS AD AO AI AQ AG AR AM AW AU AZ BS BH BD BB BZ BJ BM BT BO BA BW BR IO VG BN BF BI CV KH CM CA BQ KY CF TD CL CX CC CO KM CK CR CI CW CD DJ DM DO EC EG SV GQ ER SZ ET FK FO FJ GA GM GE GH GI GL GD GU GT GG GN GW GY HT HM HN IN ID IQ IM IL JM JP JE JO KZ KE KI XK KW KG LA LB LS LR LY MG MW MY MV ML MH MR MU MX FM MD MC MN ME MS MA MZ NA NR NP NC NZ NI NE NG NU NF MK MP OM PK PW PS PA PG PY PE PH PN PR QA CG RW SH KN LC PM VC WS SM ST SA SN RS SC SL SG SB SO ZA GS KR SS LK SD SR SY TW TJ TZ TH TL TG TK TO TT TN TM TC TV TR UG AE US UM UY VI UZ VU VA VE VN WF EH YE ZM ZW').split(' '));
const routes = new Map([['/api/v1/health','GET'],['/api/v1/search','POST'],['/api/v1/ask','POST']]);
const safe = {'Cache-Control':'no-store, no-transform','X-Content-Type-Options':'nosniff','X-Robots-Tag':'noindex'};
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const method = routes.get(url.pathname);
    const requestId = crypto.randomUUID();
    const fail = (status, code, message, seconds) => Response.json({
      schemaVersion:1, requestId, error:{code,message,httpStatus:status,retryable:status===429 || status>=500,retryAfterSeconds:seconds}
    }, {status,headers:seconds?{...safe,'Retry-After':String(seconds)}:safe});
    const offline = () => fail(503,'ORIGIN_UNAVAILABLE','Ask QBD is offline.',60);
    const busy = () => fail(429,'OVERLOADED','Please try again in a minute.',60);
    if (!method || url.search || url.protocol !== 'https:') return fail(404,'NOT_FOUND','Unknown route.');
    if (request.method !== method) return fail(405,'METHOD_NOT_ALLOWED','Unsupported method.');
    const origin = request.headers.get('Origin');
    if (origin && origin !== url.origin) return fail(403,'FORBIDDEN','Cross-origin request rejected.');
    try {
      const key = request.headers.get('CF-Connecting-IP');
      if (!key || !env.QBD_LIMIT) return offline();
      if (!(await env.QBD_LIMIT.limit({key})).success) return busy();
    } catch { return offline(); }
    const headers = new Headers({'X-Request-Id':requestId,Accept:'application/json'});
    let body;
    if (method === 'POST') {
      if (request.headers.get('Content-Type')?.split(';')[0].trim().toLowerCase() !== 'application/json' || request.headers.has('Content-Encoding')) return fail(415,'INVALID_REQUEST','JSON required.');
      const length = request.headers.get('Content-Length');
      if (!length) return fail(411,'INVALID_REQUEST','Length required.');
      if (Number(length)>32768) return fail(413,'PAYLOAD_TOO_LARGE','Request too large.');
      try {
        const data = await request.json();
        const ask = url.pathname === '/api/v1/ask';
        const fields = ask ? ['question','history','sessionId','audience','mode','retrievalMode','stream'] : ['question','mode','limit'];
        if (typeof data?.question !== 'string' || !data.question.trim() || data.question.length>1200 || Object.keys(data).some(k=>!fields.includes(k))) return fail(400,'INVALID_REQUEST','Invalid question or fields.');
        body = JSON.stringify(data);
        headers.set('Content-Type','application/json');
        if (ask && (data.stream === true || request.headers.get('Accept')?.includes('text/event-stream'))) headers.set('Accept','text/event-stream');
      } catch { return fail(400,'INVALID_REQUEST','Invalid JSON.'); }
    }
    if (env.ENABLED !== 'true' || url.hostname !== 'braiddynamics.com' || !env.QBD_ORIGIN_AUTH_TOKEN || !env.QBD_API) return offline();
    try {
      const identity=url.pathname==='/api/v1/ask'?askIdentity(request.headers):null;
      if(identity)for(const [name,value] of Object.entries(identity.headers))headers.set(name,value);
      if (regions.has(request.cf?.country)) headers.set('X-QBD-Gemini','1');
      headers.set('X-QBD-Origin-Auth',env.QBD_ORIGIN_AUTH_TOKEN);
      const controller = new AbortController();
      const stop = () => controller.abort();
      request.signal.addEventListener('abort',stop,{once:true});
      setTimeout(stop,45000);
      const res = await env.QBD_API.fetch(new Request('http://127.0.0.1:4185'+url.pathname,{method,headers,body,redirect:'manual',signal:controller.signal}));
      const type = res.headers.get('Content-Type')?.split(';')[0].trim();
      if (res.status === 429) return busy();
      if (res.status === 504) return fail(504,'TIMEOUT','Response timed out.');
      if (![200,400,413,422,503].includes(res.status) || !(type === 'application/json' || (res.status===200 && type==='text/event-stream' && headers.get('Accept')===type))) return offline();
      const outgoing=new Headers({...safe,'Content-Type':type+'; charset=utf-8'});
      if(identity?.cookie && (res.status===200 || identity.headers['X-QBD-Analytics']==='off'))outgoing.set('Set-Cookie',identity.cookie);
      return new Response(res.body,{status:res.status,headers:outgoing});
    } catch { return offline(); }
  }
};
