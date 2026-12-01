// Standalone lifetime-ladder harness.
// Copied from code/cpp/vacuum_phase_engine.cpp so the paper engine stays unchanged.
// The tick rule below matches that engine. Do not patch the paper source from here.
#include <iostream>
#include <cstdint>
#include <vector>
#include <string>
#include <cmath>
#include <random>
#include <chrono>
#include <thread>
#include <future>
#include <numeric>
#include <algorithm>
#include <iomanip>
#include <fstream>
#include <sstream>
#include <deque>
#include <set>
#include <map>
#include <span>
#include <concepts>
#include <ranges>
#include <atomic>
#include <mutex>
#include <cstdio>
#include <cstdlib>

#ifdef _WIN32
#include <io.h>
#define QBD_STDOUT_TTY() (_isatty(_fileno(stdout)) != 0)
#else
#include <unistd.h>
#define QBD_STDOUT_TTY() (isatty(STDOUT_FILENO) != 0)
#endif

// ============================================================================
// CONSTANTS & CANONICAL PRIORS
// ============================================================================
constexpr double DEFAULT_MU_0 = 0.3989422804014327;     // 1 / sqrt(2 * pi)
constexpr double DEFAULT_LAMBDA_0 = 1.718281828459045;   // e - 1
constexpr int DEFAULT_NODES = 100;
constexpr int DEFAULT_RUNS = 100;
constexpr int DEFAULT_MAX_STEPS = 1500;

// ============================================================================
// COMPACT SPARSE DIRECTED GRAPH (C++20 - ZERO EXCESS RAM)
// ============================================================================
struct TargetEdge {
    int target;
    int H;
    auto operator<=>(const TargetEdge&) const = default;
};

struct Cycle3 {
    int u;
    int v;
    int w;
    auto operator<=>(const Cycle3&) const = default;
};

class DiGraph {
public:
    int n;
    std::vector<std::vector<TargetEdge>> succ;
    std::vector<std::vector<TargetEdge>> pred;

    explicit DiGraph(int num_nodes = 0) : n(num_nodes) {
        init(num_nodes);
    }

    void init(int num_nodes) {
        n = num_nodes;
        succ.assign(n, {});
        pred.assign(n, {});
    }

    inline bool has_edge(int u, int v) const {
        if (u < 0 || u >= n || v < 0 || v >= n) return false;
        for (const auto& e : succ[u]) {
            if (e.target == v) return true;
        }
        return false;
    }

    inline int get_H(int u, int v) const {
        if (u < 0 || u >= n || v < 0 || v >= n) return 0;
        for (const auto& e : succ[u]) {
            if (e.target == v) return e.H;
        }
        return 0;
    }

    void add_edge(int u, int v, int timestamp) {
        if (u < 0 || u >= n || v < 0 || v >= n) return;
        for (auto& e : succ[u]) {
            if (e.target == v) {
                e.H = timestamp;
                for (auto& pe : pred[v]) {
                    if (pe.target == u) {
                        pe.H = timestamp;
                        return;
                    }
                }
                return;
            }
        }
        succ[u].push_back({v, timestamp});
        pred[v].push_back({u, timestamp});
    }

    void remove_edge(int u, int v) {
        if (u < 0 || u >= n || v < 0 || v >= n) return;
        for (size_t i = 0; i < succ[u].size(); ++i) {
            if (succ[u][i].target == v) {
                succ[u].erase(succ[u].begin() + i);
                break;
            }
        }
        for (size_t i = 0; i < pred[v].size(); ++i) {
            if (pred[v][i].target == u) {
                pred[v].erase(pred[v].begin() + i);
                break;
            }
        }
    }

    int max_in_height(int u) const {
        int max_h = 0;
        for (const auto& pe : pred[u]) {
            if (pe.H > max_h) {
                max_h = pe.H;
            }
        }
        return max_h;
    }
};

// ============================================================================
// COMBINATORIAL GRAPH BUILDER
// ============================================================================
DiGraph generate_bethe_fragment(int N) {
    if (N < 3) N = 3;
    DiGraph G(N);
    int current_node = 1;
    std::deque<int> queue;

    // Root (0) has 3 outgoing children
    for (int i = 0; i < 3 && current_node < N; ++i) {
        G.add_edge(0, current_node, 0);
        queue.push_back(current_node);
        current_node++;
    }

    // Internal vertices have 2 outgoing children
    while (!queue.empty() && current_node < N) {
        int parent = queue.front();
        queue.pop_front();
        for (int i = 0; i < 2 && current_node < N; ++i) {
            G.add_edge(parent, current_node, 0);
            queue.push_back(current_node);
            current_node++;
        }
    }
    return G;
}

void inject_seed_defect(DiGraph& G) {
    if (G.succ[0].empty()) return;
    int w = G.succ[0][0].target;
    if (!G.succ[w].empty()) {
        int grandchild = G.succ[w][0].target;
        G.add_edge(grandchild, 0, 1);
    }
}

// ============================================================================
// MOVE GRAMMAR & FILTERS (PUC, AEC, CYCLES)
// ============================================================================
inline bool is_permissible_puc(const DiGraph& G, int u, int v, int w) {
    if (G.has_edge(v, u)) return false;
    for (const auto& edge_vx : G.succ[v]) {
        int x = edge_vx.target;
        if (x != w && G.has_edge(x, u)) {
            return false;
        }
    }
    return true;
}

struct BFSState {
    int curr;
    int prev_h;
    int depth;
};

struct TraversalScratchpad {
    std::vector<int> min_h_reached;
    std::vector<uint32_t> visit_epoch;
    uint32_t cur_epoch = 0;
    std::vector<BFSState> queue_buffer;
};

bool pre_check_aec(const DiGraph& G, int u, int v, int H_new, int L_cut, TraversalScratchpad& scratch) {
    if (static_cast<int>(scratch.min_h_reached.size()) < G.n) {
        scratch.min_h_reached.resize(G.n, 1000000000);
        scratch.visit_epoch.resize(G.n, 0);
    }
    ++scratch.cur_epoch;
    if (scratch.cur_epoch == 0) {
        std::fill(scratch.visit_epoch.begin(), scratch.visit_epoch.end(), 0);
        scratch.cur_epoch = 1;
    }
    const uint32_t epoch = scratch.cur_epoch;

    scratch.queue_buffer.clear();
    scratch.queue_buffer.push_back({v, -1, 0});
    scratch.visit_epoch[v] = epoch;
    scratch.min_h_reached[v] = -1;

    size_t q_head = 0;
    while (q_head < scratch.queue_buffer.size()) {
        auto [curr, prev_h, depth] = scratch.queue_buffer[q_head++];

        if (depth >= L_cut) continue;

        for (const auto& succ_edge : G.succ[curr]) {
            int succ = succ_edge.target;
            int edge_h = succ_edge.H;
            if (edge_h > prev_h) { // Strictly monotone increasing
                if (succ == u && edge_h < H_new) {
                    return false; // Closed acausal monotone loop detected
                }
                int best_h = (scratch.visit_epoch[succ] == epoch) ? scratch.min_h_reached[succ] : 1000000000;
                if (edge_h < best_h) {
                    scratch.visit_epoch[succ] = epoch;
                    scratch.min_h_reached[succ] = edge_h;
                    scratch.queue_buffer.push_back({succ, edge_h, depth + 1});
                }
            }
        }
    }
    return true;
}

std::vector<Cycle3> find_all_3_cycles(const DiGraph& G) {
    std::vector<Cycle3> cycles;
    for (int u = 0; u < G.n; ++u) {
        for (const auto& e_uv : G.succ[u]) {
            int v = e_uv.target;
            for (const auto& e_vw : G.succ[v]) {
                int w = e_vw.target;
                if (G.has_edge(w, u) && u < v && u < w) {
                    cycles.push_back({u, v, w});
                }
            }
        }
    }
    return cycles;
}

struct AdditionSite {
    int u;
    int v;
    int H_new;
    int node_v;
    int node_w;
    int node_u;
};

std::vector<AdditionSite> find_legal_addition_sites(const DiGraph& G, int L_cut, TraversalScratchpad& scratch) {
    std::vector<AdditionSite> sites;
    for (int v = 0; v < G.n; ++v) {
        for (const auto& e_vw : G.succ[v]) {
            int w = e_vw.target;
            for (const auto& e_wu : G.succ[w]) {
                int u = e_wu.target;
                if (v == u || G.has_edge(u, v)) continue;
                if (!is_permissible_puc(G, u, v, w)) continue;

                int H_new = G.max_in_height(u) + 1;
                if (!pre_check_aec(G, u, v, H_new, L_cut, scratch)) continue;

                sites.push_back({u, v, H_new, v, w, u});
            }
        }
    }
    return sites;
}

// ============================================================================
// PARALLEL SCHEDULER (FOUR-STEP TICK & HOMEOSTASIS)
// ============================================================================
struct TickResult {
    bool active;
    int n3_before;
};

TickResult execute_parallel_tick(DiGraph& G, double mu, double lam, int L_cut, TraversalScratchpad& scratch, std::mt19937_64& rng, std::uniform_real_distribution<double>& dist) {
    auto cycles = find_all_3_cycles(G);
    int n3_before = static_cast<int>(cycles.size());
    auto legal_additions = find_legal_addition_sites(G, L_cut, scratch);

    if (legal_additions.empty() && cycles.empty()) {
        return {false, n3_before};
    }

    std::vector<int> stress_map(G.n, 0);
    for (const auto& c : cycles) {
        stress_map[c.u]++;
        stress_map[c.v]++;
        stress_map[c.w]++;
    }

    std::vector<std::pair<std::pair<int, int>, int>> A;
    for (const auto& site : legal_additions) {
        int s_add = stress_map[site.node_v] + stress_map[site.node_w] + stress_map[site.node_u];
        double P_acc = std::exp(-mu * s_add);
        if (dist(rng) < P_acc) {
            A.push_back({{site.u, site.v}, site.H_new});
        }
    }

    std::vector<std::pair<int, int>> D;
    for (const auto& c : cycles) {
        int s_del = std::max(0, stress_map[c.u] + stress_map[c.v] + stress_map[c.w] - 1);
        double Q_del = std::min(1.0, 0.5 * (1.0 + lam * s_del) * std::exp(-mu * s_del));
        if (dist(rng) < Q_del) {
            int choice = std::uniform_int_distribution<int>(0, 2)(rng);
            if (choice == 0) D.push_back({c.u, c.v});
            else if (choice == 1) D.push_back({c.v, c.w});
            else D.push_back({c.w, c.u});
        }
    }

    std::set<std::pair<int, int>> a_edge_set;
    for (const auto& item : A) a_edge_set.insert(item.first);

    size_t added_count = 0;
    for (const auto& [edge, h_new] : A) {
        int u = edge.first;
        int v = edge.second;
        if (u != v && !a_edge_set.contains({v, u})) {
            G.add_edge(u, v, h_new);
            ++added_count;
        }
    }

    for (const auto& [u, v] : D) {
        if (G.has_edge(u, v)) {
            G.remove_edge(u, v);
        }
    }

    // Homeostatic Equilibrium Check (Physical Stasis: Delta t_phys == 0)
    if (added_count == 0 && D.empty()) {
        return {false, n3_before};
    }

    return {true, n3_before};
}

struct EvolveOutcome {
    int n3_final;
    int steps;
    bool halted_quiet;
};

EvolveOutcome evolve_graph_to_equilibrium(
    DiGraph& G,
    double mu,
    double lam,
    int max_steps,
    TraversalScratchpad& scratch,
    std::mt19937_64& rng,
    int quiet_ticks_threshold = 1,
    const std::vector<int>* horizons = nullptr,
    std::vector<int>* n3_at = nullptr,
    std::atomic<long long>* tick_counter = nullptr) {
    int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(G.n))) + 3);
    std::uniform_real_distribution<double> dist(0.0, 1.0);

    std::vector<int> recorded;
    if (horizons) recorded.assign(horizons->size(), -1);
    size_t hidx = 0;

    auto stamp_horizons = [&](int tick, int n3_after) {
        if (!horizons) return;
        while (hidx < horizons->size() && (*horizons)[hidx] < tick) ++hidx;
        while (hidx < horizons->size() && (*horizons)[hidx] == tick) {
            recorded[hidx] = n3_after;
            ++hidx;
        }
    };
    auto fill_unreached = [&](int n3_exit) {
        if (!n3_at || !horizons) return;
        for (int& slot : recorded) {
            if (slot < 0) slot = n3_exit;
        }
        *n3_at = recorded;
    };

    int quiet_count = 0;
    for (int step = 0; step < max_steps; ++step) {
        int tick = step + 1;
        TickResult tr = execute_parallel_tick(G, mu, lam, L_cut, scratch, rng, dist);
        if (tick_counter) tick_counter->fetch_add(1, std::memory_order_relaxed);

        bool stopping = false;
        if (!tr.active) {
            quiet_count++;
            if (quiet_count >= quiet_ticks_threshold) stopping = true;
        } else {
            quiet_count = 0;
        }

        bool horizon_due = horizons && hidx < horizons->size() && (*horizons)[hidx] <= tick;
        if (stopping || horizon_due) {
            int n3_after = static_cast<int>(find_all_3_cycles(G).size());
            stamp_horizons(tick, n3_after);
            if (stopping) {
                fill_unreached(n3_after);
                return {n3_after, tick, true};
            }
        }
    }
    int n3_final = static_cast<int>(find_all_3_cycles(G).size());
    stamp_horizons(max_steps, n3_final);
    fill_unreached(n3_final);
    return {n3_final, max_steps, false};
}

// ============================================================================
// TRAJECTORY RESULT DATA & STATISTICS
// ============================================================================
struct TrajectoryResult {
    int seed;
    int n3_final;
    int steps;
    double rho3_final;
    bool survived;
    bool halted_quiet;
};

struct EnsembleStats {
    int N;
    int total_runs;
    int survivors;
    int quiet_arrests;
    int horizon_censored;
    int extinct_runs;
    double p_surv;
    double p_surv_stderr;
    double p_quiet_arrest;
    double p_horizon_censored;
    double avg_steps_quiet_arrest;
    double avg_steps_extinct;
    double mean_n3;
    double std_n3;
    double median_n3;
    double mean_rho3;
    double std_rho3;
    double median_rho3;
    double fano_factor;
    double skewness;
    double mean_n3_qsd;
    double median_n3_qsd;
    double mean_rho3_qsd;
    double median_rho3_qsd;
    double avg_steps;
    double elapsed_ms;
};

EnsembleStats compute_ensemble_stats(int N, const std::vector<TrajectoryResult>& results, double elapsed_ms) {
    EnsembleStats stats{};
    stats.N = N;
    stats.total_runs = static_cast<int>(results.size());
    stats.elapsed_ms = elapsed_ms;

    if (results.empty()) return stats;

    std::vector<double> n3_vals;
    std::vector<double> rho_vals;
    std::vector<double> n3_qsd_vals;
    std::vector<double> rho_qsd_vals;
    std::vector<double> step_vals;
    std::vector<double> quiet_arrest_steps;
    std::vector<double> extinct_steps;

    for (const auto& r : results) {
        n3_vals.push_back(r.n3_final);
        rho_vals.push_back(r.rho3_final);
        step_vals.push_back(r.steps);
        if (r.survived) {
            stats.survivors++;
            n3_qsd_vals.push_back(r.n3_final);
            rho_qsd_vals.push_back(r.rho3_final);
            if (r.halted_quiet) {
                stats.quiet_arrests++;
                quiet_arrest_steps.push_back(r.steps);
            } else {
                stats.horizon_censored++;
            }
        } else {
            stats.extinct_runs++;
            extinct_steps.push_back(r.steps);
        }
    }

    stats.p_surv = static_cast<double>(stats.survivors) / stats.total_runs;
    stats.p_surv_stderr = std::sqrt(stats.p_surv * (1.0 - stats.p_surv) / stats.total_runs);
    stats.p_quiet_arrest = static_cast<double>(stats.quiet_arrests) / stats.total_runs;
    stats.p_horizon_censored = static_cast<double>(stats.horizon_censored) / stats.total_runs;

    auto compute_mean = [](const std::vector<double>& v) {
        if (v.empty()) return 0.0;
        return std::accumulate(v.begin(), v.end(), 0.0) / v.size();
    };

    auto compute_std = [](const std::vector<double>& v, double mean) {
        if (v.size() < 2) return 0.0;
        double sum_sq = 0.0;
        for (double x : v) sum_sq += (x - mean) * (x - mean);
        return std::sqrt(sum_sq / (v.size() - 1));
    };

    auto compute_median = [](std::vector<double> v) {
        if (v.empty()) return 0.0;
        std::sort(v.begin(), v.end());
        size_t mid = v.size() / 2;
        if (v.size() % 2 == 0) {
            return (v[mid - 1] + v[mid]) / 2.0;
        }
        return v[mid];
    };

    stats.mean_n3 = compute_mean(n3_vals);
    stats.std_n3 = compute_std(n3_vals, stats.mean_n3);
    stats.median_n3 = compute_median(n3_vals);

    stats.mean_rho3 = compute_mean(rho_vals);
    stats.std_rho3 = compute_std(rho_vals, stats.mean_rho3);
    stats.median_rho3 = compute_median(rho_vals);

    double var_n3 = (stats.total_runs > 1) ? (stats.std_n3 * stats.std_n3) : 0.0;
    stats.fano_factor = (stats.mean_n3 > 0.0) ? (var_n3 / stats.mean_n3) : 0.0;

    double skewness = 0.0;
    if (stats.std_n3 > 0.0) {
        for (double x : n3_vals) {
            skewness += std::pow((x - stats.mean_n3) / stats.std_n3, 3.0);
        }
        skewness /= stats.total_runs;
    }
    stats.skewness = skewness;

    stats.mean_n3_qsd = compute_mean(n3_qsd_vals);
    stats.median_n3_qsd = compute_median(n3_qsd_vals);

    stats.mean_rho3_qsd = compute_mean(rho_qsd_vals);
    stats.median_rho3_qsd = compute_median(rho_qsd_vals);

    stats.avg_steps = compute_mean(step_vals);
    stats.avg_steps_quiet_arrest = compute_mean(quiet_arrest_steps);
    stats.avg_steps_extinct = compute_mean(extinct_steps);

    return stats;
}

// ============================================================================
// MULTITHREADED ENSEMBLE RUNNER
// ============================================================================
std::vector<TrajectoryResult> run_ensemble(int N, int runs, int max_steps, double mu, double lam, uint64_t base_seed, int num_threads, int quiet_ticks = 1) {
    if (num_threads <= 0) num_threads = std::max(1u, std::thread::hardware_concurrency());

    std::vector<TrajectoryResult> all_results(runs);
    std::vector<std::future<void>> futures;

    int chunk_size = (runs + num_threads - 1) / num_threads;

    for (int t = 0; t < num_threads; ++t) {
        int start_idx = t * chunk_size;
        int end_idx = std::min(runs, start_idx + chunk_size);
        if (start_idx >= end_idx) continue;

        futures.push_back(std::async(std::launch::async, [&, start_idx, end_idx, t]() {
            TraversalScratchpad scratch;
            scratch.min_h_reached.assign(N, 1000000000);
            scratch.visit_epoch.assign(N, 0);
            scratch.cur_epoch = 0;

            for (int i = start_idx; i < end_idx; ++i) {
                uint64_t seed = base_seed + i;
                std::mt19937_64 rng(seed);

                DiGraph G = generate_bethe_fragment(N);
                inject_seed_defect(G);

                auto outcome = evolve_graph_to_equilibrium(G, mu, lam, max_steps, scratch, rng, quiet_ticks);
                double rho3 = static_cast<double>(outcome.n3_final) / N;
                bool survived = (outcome.n3_final > 0);

                all_results[i] = TrajectoryResult{
                    .seed = static_cast<int>(seed),
                    .n3_final = outcome.n3_final,
                    .steps = outcome.steps,
                    .rho3_final = rho3,
                    .survived = survived,
                    .halted_quiet = outcome.halted_quiet
                };
            }
        }));
    }

    for (auto& f : futures) {
        f.get();
    }

    return all_results;
}

// ============================================================================
// GEOMETRIC-PHASE LIFETIME LADDER (harness only)
// ============================================================================
enum class ExitKind { Extinct, Frozen, Censored };

struct LifetimeRow {
    int N = 0;
    uint64_t seed = 0;
    int n3_final = 0;
    int steps = 0;
    double rho3 = 0.0;
    ExitKind kind = ExitKind::Extinct;
    std::vector<int> n3_at;
};

struct LifetimeProgress {
    std::atomic<int> traj_done{0};
    std::atomic<int> extinct{0};
    std::atomic<int> frozen{0};
    std::atomic<int> censored{0};
    std::atomic<long long> ticks{0};
    int traj_total = 0;
    int N = 0;
    int size_index = 0;
    int size_count = 0;
    std::chrono::steady_clock::time_point wall_start{};
    std::chrono::steady_clock::time_point size_start{};
    std::mutex fit_mu;
    std::vector<std::pair<int, double>> completed_sec_per_traj;
    std::vector<int> future_N;
    int future_runs = 0;
};

std::string format_hms(double seconds) {
    if (!(seconds >= 0.0) || !std::isfinite(seconds)) return "--:--:--";
    long long s = static_cast<long long>(seconds + 0.5);
    long long h = s / 3600;
    long long m = (s % 3600) / 60;
    long long sec = s % 60;
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%02lld:%02lld:%02lld", h, m, sec);
    return buf;
}

double lifetime_scale_exponent(const std::vector<std::pair<int, double>>& hist) {
    double alpha = 1.5;
    if (hist.size() >= 2) {
        const auto& a = hist[hist.size() - 2];
        const auto& b = hist[hist.size() - 1];
        if (a.second > 0.0 && b.second > 0.0 && b.first > a.first) {
            alpha = std::log(b.second / a.second) / std::log(static_cast<double>(b.first) / static_cast<double>(a.first));
        }
    }
    if (alpha < 0.5) alpha = 0.5;
    if (alpha > 3.5) alpha = 3.5;
    return alpha;
}

double estimate_eta_seconds(LifetimeProgress& p) {
    int done = p.traj_done.load(std::memory_order_relaxed);
    if (done < 1) return -1.0;
    double size_elapsed = std::chrono::duration<double>(std::chrono::steady_clock::now() - p.size_start).count();
    double sec_per = size_elapsed / static_cast<double>(done);
    double remain = static_cast<double>(p.traj_total - done) * sec_per;
    std::vector<std::pair<int, double>> hist;
    std::vector<int> future;
    {
        std::lock_guard<std::mutex> lock(p.fit_mu);
        hist = p.completed_sec_per_traj;
        future = p.future_N;
    }
    double alpha = lifetime_scale_exponent(hist);
    for (int Nf : future) {
        double scale = (p.N > 0 && Nf > 0)
            ? std::pow(static_cast<double>(Nf) / static_cast<double>(p.N), alpha)
            : 1.0;
        remain += static_cast<double>(p.future_runs) * sec_per * scale;
    }
    return remain;
}

void render_lifetime_line(
    LifetimeProgress& p,
    int& last_len,
    long long& prev_ticks,
    std::chrono::steady_clock::time_point& prev_mark,
    bool force_newline) {
    auto now = std::chrono::steady_clock::now();
    long long ticks = p.ticks.load(std::memory_order_relaxed);
    double dt = std::chrono::duration<double>(now - prev_mark).count();
    double tick_rate = 0.0;
    bool waiting = false;
    if (dt >= 0.05) {
        long long dticks = ticks - prev_ticks;
        tick_rate = static_cast<double>(dticks) / dt;
        waiting = dticks == 0 && p.traj_done.load(std::memory_order_relaxed) < p.traj_total;
        prev_ticks = ticks;
        prev_mark = now;
    }
    int done = p.traj_done.load(std::memory_order_relaxed);
    int total = std::max(1, p.traj_total);
    int pct = std::min(100, done * 100 / total);
    const int width = 18;
    int filled = pct * width / 100;
    std::string bar = "[";
    for (int i = 0; i < width; ++i) {
        if (filled >= width || i < filled) bar.push_back('=');
        else if (i == filled) bar.push_back('>');
        else bar.push_back(' ');
    }
    bar.push_back(']');
    double elapsed = std::chrono::duration<double>(now - p.wall_start).count();
    char line[320];
    std::snprintf(
        line, sizeof(line),
        "%d/%d N=%-4d %3d/%-3d %s %3d%%  el %s  eta %s  %6.0f tick/s  ext %d frz %d cen %d%s",
        p.size_index, p.size_count, p.N, done, p.traj_total, bar.c_str(), pct,
        format_hms(elapsed).c_str(), format_hms(estimate_eta_seconds(p)).c_str(), tick_rate,
        p.extinct.load(std::memory_order_relaxed),
        p.frozen.load(std::memory_order_relaxed),
        p.censored.load(std::memory_order_relaxed),
        waiting ? "  WAIT" : "");
    std::string text(line);
    if (static_cast<int>(text.size()) < last_len) {
        text.append(static_cast<size_t>(last_len - static_cast<int>(text.size())), ' ');
    }
    last_len = static_cast<int>(text.size());
    if (force_newline || !QBD_STDOUT_TTY()) {
        std::cout << text << "\n";
        last_len = 0;
    } else {
        std::cout << "\r" << text << std::flush;
    }
}

const char* exit_kind_name(ExitKind k) {
    if (k == ExitKind::Frozen) return "frozen";
    if (k == ExitKind::Censored) return "censored";
    return "extinct";
}

std::vector<int> parse_int_list(const std::string& spec) {
    std::vector<int> out;
    std::stringstream ss(spec);
    std::string item;
    while (std::getline(ss, item, ',')) {
        std::size_t a = item.find_first_not_of(" \t");
        if (a == std::string::npos) continue;
        std::size_t b = item.find_last_not_of(" \t");
        out.push_back(std::stoi(item.substr(a, b - a + 1)));
    }
    return out;
}

double median_of(std::vector<double> v) {
    if (v.empty()) return 0.0;
    std::sort(v.begin(), v.end());
    std::size_t mid = v.size() / 2;
    if (v.size() % 2 == 0) return (v[mid - 1] + v[mid]) / 2.0;
    return v[mid];
}

struct SizeSummary {
    int N = 0;
    int runs = 0;
    int extinct = 0;
    int frozen = 0;
    int censored = 0;
    double median_steps_extinct = 0.0;
    double mean_steps_extinct = 0.0;
    double mean_rho_qsd = 0.0;
    double mean_n3_qsd = 0.0;
    double fano_n3 = 0.0;
    double wall_s = 0.0;
    std::vector<double> alive_frac;
};

int run_lifetime_ladder(
    const std::vector<int>& sizes,
    int runs,
    int max_steps,
    double mu,
    double lam,
    uint64_t base_seed,
    int num_threads,
    int quiet_ticks,
    std::vector<int> horizons,
    const std::string& traj_csv,
    const std::string& summary_csv) {

    if (sizes.empty() || runs < 1 || max_steps < 1) {
        std::cerr << "Lifetime ladder needs at least one size, runs >= 1, and steps >= 1.\n";
        return 1;
    }
    std::sort(horizons.begin(), horizons.end());
    horizons.erase(std::unique(horizons.begin(), horizons.end()), horizons.end());
    std::vector<int> kept;
    for (int h : horizons) if (h >= 1 && h <= max_steps) kept.push_back(h);
    if (kept.empty() || kept.back() != max_steps) kept.push_back(max_steps);
    horizons.swap(kept);
    if (num_threads <= 0) num_threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));

    std::cout << "================================================================================\n";
    std::cout << "  QBD geometric-phase lifetime ladder\n";
    std::cout << "  Separate harness. code/cpp/vacuum_phase_engine.cpp is not modified.\n";
    std::cout << "================================================================================\n";
    std::cout << "  sizes:";
    for (int N : sizes) std::cout << " " << N;
    std::cout << "\n  runs/size: " << runs << "    max ticks: " << max_steps
              << "    quiet ticks: " << quiet_ticks << "\n";
    std::cout << std::setprecision(8) << "  mu: " << mu << "    lambda: " << lam
              << "    seed: " << base_seed << "    threads: " << num_threads << "\n";
    std::cout << "  horizons (N3 after tick):";
    for (int h : horizons) std::cout << " " << h;
    std::cout << "\n  trajectories: " << traj_csv << "\n  summary:      " << summary_csv << "\n";
    std::cout << "--------------------------------------------------------------------------------\n" << std::flush;

    std::ofstream traj_out(traj_csv);
    if (!traj_out) {
        std::cerr << "Could not open trajectory CSV: " << traj_csv << "\n";
        return 1;
    }
    traj_out << "N,seed,n3_final,steps,rho3,exit";
    for (int h : horizons) traj_out << ",n3_after_t" << h;
    traj_out << "\n";
    traj_out.flush();

    LifetimeProgress progress;
    progress.wall_start = std::chrono::steady_clock::now();
    progress.size_count = static_cast<int>(sizes.size());
    progress.future_runs = runs;
    std::vector<SizeSummary> summaries;
    const bool tty = QBD_STDOUT_TTY();

    for (int si = 0; si < static_cast<int>(sizes.size()); ++si) {
        int N = sizes[static_cast<size_t>(si)];
        progress.N = N;
        progress.size_index = si + 1;
        progress.traj_total = runs;
        progress.traj_done.store(0);
        progress.extinct.store(0);
        progress.frozen.store(0);
        progress.censored.store(0);
        progress.ticks.store(0);
        progress.size_start = std::chrono::steady_clock::now();
        progress.future_N.assign(sizes.begin() + si + 1, sizes.end());

        DiGraph probe = generate_bethe_fragment(N);
        inject_seed_defect(probe);
        int seed_n3 = static_cast<int>(find_all_3_cycles(probe).size());
        if (seed_n3 != 1) {
            std::cerr << "\nSeed defect on N=" << N << " produced N3=" << seed_n3
                      << " (expected 1). Ladder aborted.\n";
            return 1;
        }

        std::vector<LifetimeRow> rows(static_cast<size_t>(runs));
        std::vector<std::future<void>> futures;
        int chunk = (runs + num_threads - 1) / num_threads;
        for (int t = 0; t < num_threads; ++t) {
            int begin = t * chunk;
            int end = std::min(runs, begin + chunk);
            if (begin >= end) continue;
            futures.push_back(std::async(std::launch::async, [&, begin, end, N, si]() {
                TraversalScratchpad scratch;
                scratch.min_h_reached.assign(static_cast<size_t>(N), 1000000000);
                scratch.visit_epoch.assign(static_cast<size_t>(N), 0);
                for (int i = begin; i < end; ++i) {
                    uint64_t seed = base_seed + static_cast<uint64_t>(si) * 1000003ull + static_cast<uint64_t>(i);
                    std::mt19937_64 rng(seed);
                    DiGraph G = generate_bethe_fragment(N);
                    inject_seed_defect(G);
                    std::vector<int> n3_at;
                    auto outcome = evolve_graph_to_equilibrium(
                        G, mu, lam, max_steps, scratch, rng, quiet_ticks,
                        &horizons, &n3_at, &progress.ticks);
                    ExitKind kind = ExitKind::Censored;
                    if (outcome.n3_final <= 0) kind = ExitKind::Extinct;
                    else if (outcome.halted_quiet) kind = ExitKind::Frozen;
                    rows[static_cast<size_t>(i)] = LifetimeRow{
                        N, seed, outcome.n3_final, outcome.steps,
                        static_cast<double>(outcome.n3_final) / static_cast<double>(N),
                        kind, std::move(n3_at)};
                    if (kind == ExitKind::Extinct) progress.extinct.fetch_add(1, std::memory_order_relaxed);
                    else if (kind == ExitKind::Frozen) progress.frozen.fetch_add(1, std::memory_order_relaxed);
                    else progress.censored.fetch_add(1, std::memory_order_relaxed);
                    progress.traj_done.fetch_add(1, std::memory_order_relaxed);
                }
            }));
        }

        int last_len = 0;
        long long prev_ticks = 0;
        auto prev_mark = std::chrono::steady_clock::now();
        while (true) {
            bool finished = true;
            for (auto& f : futures) {
                if (f.wait_for(std::chrono::milliseconds(0)) != std::future_status::ready) {
                    finished = false;
                    break;
                }
            }
            render_lifetime_line(progress, last_len, prev_ticks, prev_mark, !tty);
            if (finished) break;
            std::this_thread::sleep_for(std::chrono::milliseconds(tty ? 250 : 1000));
        }
        for (auto& f : futures) f.get();
        if (tty) render_lifetime_line(progress, last_len, prev_ticks, prev_mark, true);

        double wall_s = std::chrono::duration<double>(std::chrono::steady_clock::now() - progress.size_start).count();
        {
            std::lock_guard<std::mutex> lock(progress.fit_mu);
            progress.completed_sec_per_traj.push_back({N, wall_s / static_cast<double>(std::max(1, runs))});
        }

        SizeSummary summary;
        summary.N = N;
        summary.runs = runs;
        summary.wall_s = wall_s;
        summary.alive_frac.assign(horizons.size(), 0.0);
        std::vector<double> extinct_steps;
        std::vector<double> qsd_rho;
        std::vector<double> qsd_n3;
        std::vector<double> all_n3;
        for (const auto& row : rows) {
            all_n3.push_back(static_cast<double>(row.n3_final));
            if (row.kind == ExitKind::Extinct) {
                summary.extinct++;
                extinct_steps.push_back(static_cast<double>(row.steps));
            } else if (row.kind == ExitKind::Frozen) {
                summary.frozen++;
                qsd_rho.push_back(row.rho3);
                qsd_n3.push_back(static_cast<double>(row.n3_final));
            } else {
                summary.censored++;
                qsd_rho.push_back(row.rho3);
                qsd_n3.push_back(static_cast<double>(row.n3_final));
            }
            for (std::size_t h = 0; h < horizons.size() && h < row.n3_at.size(); ++h) {
                if (row.n3_at[h] > 0) summary.alive_frac[h] += 1.0;
            }
            traj_out << row.N << "," << row.seed << "," << row.n3_final << "," << row.steps << ","
                     << std::setprecision(8) << row.rho3 << "," << exit_kind_name(row.kind);
            for (int n3h : row.n3_at) traj_out << "," << n3h;
            traj_out << "\n";
        }
        traj_out.flush();
        for (double& frac : summary.alive_frac) frac /= static_cast<double>(runs);
        summary.median_steps_extinct = median_of(extinct_steps);
        if (!extinct_steps.empty()) {
            summary.mean_steps_extinct = std::accumulate(extinct_steps.begin(), extinct_steps.end(), 0.0)
                / static_cast<double>(extinct_steps.size());
        }
        if (!qsd_rho.empty()) {
            summary.mean_rho_qsd = std::accumulate(qsd_rho.begin(), qsd_rho.end(), 0.0) / static_cast<double>(qsd_rho.size());
            summary.mean_n3_qsd = std::accumulate(qsd_n3.begin(), qsd_n3.end(), 0.0) / static_cast<double>(qsd_n3.size());
        }
        double mean_n3 = std::accumulate(all_n3.begin(), all_n3.end(), 0.0) / static_cast<double>(runs);
        double var = 0.0;
        for (double x : all_n3) var += (x - mean_n3) * (x - mean_n3);
        if (runs > 1) var /= static_cast<double>(runs - 1);
        summary.fano_n3 = (mean_n3 > 0.0) ? var / mean_n3 : 0.0;
        summaries.push_back(summary);

        std::cout << std::fixed << "  N=" << N
                  << "  extinct " << summary.extinct
                  << "  frozen " << summary.frozen
                  << "  censored " << summary.censored
                  << "  median extinction tick " << std::setprecision(1) << summary.median_steps_extinct
                  << " (" << extinct_steps.size() << (extinct_steps.size() == 1 ? " death)" : " deaths)")
                  << "  rho_QSD " << std::setprecision(4) << summary.mean_rho_qsd
                  << "  wall " << std::setprecision(1) << wall_s << "s\n  S(t):";
        for (std::size_t h = 0; h < horizons.size(); ++h) {
            std::cout << "  t" << horizons[h] << "=" << std::setprecision(2) << summary.alive_frac[h];
        }
        std::cout << "\n" << std::flush;
    }

    std::ofstream sum_out(summary_csv);
    if (!sum_out) {
        std::cerr << "Could not open summary CSV: " << summary_csv << "\n";
        return 1;
    }
    sum_out << "N,runs,extinct,frozen,censored,median_steps_extinct,mean_steps_extinct,"
               "mean_rho_qsd,mean_n3_qsd,fano_n3,wall_s";
    for (int h : horizons) sum_out << ",S_t" << h;
    sum_out << "\n";
    for (const auto& s : summaries) {
        sum_out << s.N << "," << s.runs << "," << s.extinct << "," << s.frozen << "," << s.censored << ","
                << std::setprecision(6) << s.median_steps_extinct << "," << s.mean_steps_extinct << ","
                << s.mean_rho_qsd << "," << s.mean_n3_qsd << "," << s.fano_n3 << "," << s.wall_s;
        for (double frac : s.alive_frac) sum_out << "," << std::setprecision(6) << frac;
        sum_out << "\n";
    }

    std::cout << "--------------------------------------------------------------------------------\n";
    std::cout << "Lifetime ratios (median extinction tick). Growth with N is a metastable well.\n";
    for (std::size_t i = 1; i < summaries.size(); ++i) {
        const auto& a = summaries[i - 1];
        const auto& b = summaries[i];
        std::cout << "  N=" << b.N << " / N=" << a.N << "  ";
        if (a.median_steps_extinct > 0.0 && a.extinct > 0 && b.extinct > 0) {
            std::cout << "tau ratio " << std::fixed << std::setprecision(2)
                      << (b.median_steps_extinct / a.median_steps_extinct);
        } else {
            std::cout << "tau ratio unavailable (a size has no extinctions)";
        }
        std::cout << "    rho_QSD " << std::setprecision(4) << a.mean_rho_qsd
                  << " -> " << b.mean_rho_qsd << "\n";
    }
    std::cout << "================================================================================\n";
    return 0;
}

void print_lifetime_help() {
    std::cout
        << "Usage: lifetime_ladder --lifetime [options]\n\n"
        << "  --sizes LIST        Comma-separated graph sizes (default: 40,80,160,320,640)\n"
        << "  -r, --runs INT      Trajectories per size (default: 32)\n"
        << "  -s, --steps INT     Max ticks per trajectory (default: 1500)\n"
        << "  -m, --mu FLOAT      Friction (default: 0.3989422804)\n"
        << "  -l, --lambda FLOAT  Catalysis (default: 1.718281828)\n"
        << "      --seed INT      Base RNG seed (default: 0)\n"
        << "  -t, --threads INT   Worker threads (default: hardware)\n"
        << "  -k, --quiet-ticks   Consecutive quiet ticks to stop (default: 1)\n"
        << "      --horizons LIST Ticks at which N3 is recorded\n"
        << "      --csv PATH      Per-trajectory CSV\n"
        << "      --summary PATH  Per-size summary CSV\n";
}

int run_lifetime_from_args(int argc, char* argv[]) {
    std::vector<int> sizes = {40, 80, 160, 320, 640};
    int runs = 32;
    int max_steps = 1500;
    double mu = DEFAULT_MU_0;
    double lam = DEFAULT_LAMBDA_0;
    uint64_t seed = 0;
    int threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));
    int quiet_ticks = 1;
    std::vector<int> horizons = {25, 50, 100, 200, 400, 800, 1500};
    std::string csv_path;
    std::string summary_path;
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        auto need = [&](const char* name) -> const char* {
            if (i + 1 >= argc) {
                std::cerr << "Missing value for " << name << "\n";
                std::exit(1);
            }
            return argv[++i];
        };
        if (arg == "--lifetime") continue;
        if (arg == "-h" || arg == "--help") {
            print_lifetime_help();
            return 0;
        } else if (arg == "--sizes") {
            sizes = parse_int_list(need("--sizes"));
        } else if (arg == "-r" || arg == "--runs") {
            runs = std::stoi(need("--runs"));
        } else if (arg == "-s" || arg == "--steps") {
            max_steps = std::stoi(need("--steps"));
        } else if (arg == "-m" || arg == "--mu") {
            mu = std::stod(need("--mu"));
        } else if (arg == "-l" || arg == "--lambda") {
            lam = std::stod(need("--lambda"));
        } else if (arg == "--seed") {
            seed = std::stoull(need("--seed"));
        } else if (arg == "-t" || arg == "--threads") {
            threads = std::stoi(need("--threads"));
        } else if (arg == "-k" || arg == "--quiet-ticks") {
            quiet_ticks = std::stoi(need("--quiet-ticks"));
        } else if (arg == "--horizons") {
            horizons = parse_int_list(need("--horizons"));
        } else if (arg == "--csv") {
            csv_path = need("--csv");
        } else if (arg == "--summary") {
            summary_path = need("--summary");
        } else {
            std::cerr << "Unknown option: " << arg << "\n";
            print_lifetime_help();
            return 1;
        }
    }
    if (csv_path.empty()) csv_path = "lifetime_trajectories.csv";
    if (summary_path.empty()) summary_path = "lifetime_summary.csv";
    return run_lifetime_ladder(sizes, runs, max_steps, mu, lam, seed, threads, quiet_ticks, horizons, csv_path, summary_path);
}

// ============================================================================
// CLI OPTIONS & ENTRY POINT
// ============================================================================
void print_banner() {
    std::cout << "================================================================================\n";
    std::cout << "  QBD Vacuum Phase Simulation Engine (C++20 Compact Sparse Multi-Threaded)\n";
    std::cout << "  Constitutive Stochastic Rewrite System on Timestamped Bethe DAGs\n";
    std::cout << "================================================================================\n";
}

void print_help(const char* prog_name) {
    std::cout << "Usage: " << prog_name << " [options]\n\n"
              << "Options:\n"
              << "  -N, --nodes [int]       Number of vertices in Bethe substrate (default: 100)\n"
              << "  -r, --runs [int]        Number of Monte Carlo trajectories (default: 100)\n"
              << "  -s, --steps [int]       Max discrete simulation ticks (default: 1500)\n"
              << "  -m, --mu [float]        Friction parameter mu (default: 0.3989422804)\n"
              << "  -l, --lambda [float]    Defect release parameter lambda (default: 1.718281828)\n"
              << "      --seed [int]        Base RNG seed (default: 0)\n"
              << "  -t, --threads [int]     Number of worker threads (default: hardware concurrency)\n"
              << "  -k, --quiet-ticks [int] Consecutive quiet ticks to declare homeostatic stasis (default: 1)\n"
              << "  -o, --csv [file]        Output CSV file to save per-trajectory records\n"
              << "      --smoke-test        Execute quick N=10 smoke test (100 runs)\n"
              << "  -h, --help              Display this help message\n";
}

int main(int argc, char* argv[]) {
    for (int i = 1; i < argc; ++i) {
        if (std::string(argv[i]) == "--lifetime") {
            return run_lifetime_from_args(argc, argv);
        }
    }
    int N = DEFAULT_NODES;
    int runs = DEFAULT_RUNS;
    int max_steps = DEFAULT_MAX_STEPS;
    double mu = DEFAULT_MU_0;
    double lam = DEFAULT_LAMBDA_0;
    uint64_t seed = 0;
    int num_threads = std::max(1u, std::thread::hardware_concurrency());
    int quiet_ticks = 1;
    std::string csv_path = "";

    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "-h" || arg == "--help") {
            print_banner();
            print_help(argv[0]);
            return 0;
        } else if (arg == "-N" || arg == "--nodes") {
            if (i + 1 < argc) N = std::stoi(argv[++i]);
        } else if (arg == "-r" || arg == "--runs") {
            if (i + 1 < argc) runs = std::stoi(argv[++i]);
        } else if (arg == "-s" || arg == "--steps") {
            if (i + 1 < argc) max_steps = std::stoi(argv[++i]);
        } else if (arg == "-m" || arg == "--mu") {
            if (i + 1 < argc) mu = std::stod(argv[++i]);
        } else if (arg == "-l" || arg == "--lambda") {
            if (i + 1 < argc) lam = std::stod(argv[++i]);
        } else if (arg == "--seed") {
            if (i + 1 < argc) seed = std::stoull(argv[++i]);
        } else if (arg == "-t" || arg == "--threads") {
            if (i + 1 < argc) num_threads = std::stoi(argv[++i]);
        } else if (arg == "-k" || arg == "--quiet-ticks") {
            if (i + 1 < argc) quiet_ticks = std::stoi(argv[++i]);
        } else if (arg == "-o" || arg == "--csv") {
            if (i + 1 < argc) csv_path = argv[++i];
        } else if (arg == "--smoke-test") {
            N = 10;
            runs = 100;
        } else {
            std::cerr << "Unknown option: " << arg << " (use --help for options)\n";
            return 1;
        }
    }

    print_banner();

    std::cout << "[Configuration]\n"
              << "  Graph Vertices (N):    " << N << "\n"
              << "  Trajectories (M):      " << runs << "\n"
              << "  Max Steps (T):         " << max_steps << "\n"
              << "  Friction mu:           " << std::fixed << std::setprecision(6) << mu << "\n"
              << "  Relaxation lambda:     " << std::fixed << std::setprecision(6) << lam << "\n"
              << "  Quiet Ticks (K):       " << quiet_ticks << "\n"
              << "  Base Seed:             " << seed << "\n"
              << "  Worker Threads:        " << num_threads << "\n";
    if (!csv_path.empty()) {
        std::cout << "  Output CSV:            " << csv_path << "\n";
    }
    std::cout << "--------------------------------------------------------------------------------\n";
    std::cout << "Executing Monte Carlo ensemble simulation...\n";

    auto start_time = std::chrono::high_resolution_clock::now();
    auto results = run_ensemble(N, runs, max_steps, mu, lam, seed, num_threads, quiet_ticks);
    auto end_time = std::chrono::high_resolution_clock::now();

    double elapsed_ms = std::chrono::duration<double, std::milli>(end_time - start_time).count();
    auto stats = compute_ensemble_stats(N, results, elapsed_ms);

    std::cout << "\n============================== RESULTS SUMMARY ==============================\n";
    std::cout << std::left << std::setw(32) << "Total Trajectories Completed:" << stats.total_runs << "\n";
    std::cout << std::left << std::setw(32) << "Wall-Clock Duration:" << std::fixed << std::setprecision(2) << stats.elapsed_ms << " ms ("
              << std::setprecision(1) << (stats.elapsed_ms / stats.total_runs * 1000.0) << " us / trajectory)\n";
    std::cout << std::left << std::setw(32) << "Throughput:" << std::fixed << std::setprecision(0)
              << (stats.total_runs / (stats.elapsed_ms / 1000.0)) << " trajectories / second\n";
    std::cout << "--------------------------------------------------------------------------------\n";
    std::cout << std::left << std::setw(32) << "Survival Fraction (p_surv):" << std::fixed << std::setprecision(4)
              << stats.p_surv << " +/- " << stats.p_surv_stderr << " (" << stats.survivors << " / " << stats.total_runs << ")\n";
    std::cout << std::left << std::setw(32) << "  Quiet-Tick Arrest (tau_K):" << std::fixed << std::setprecision(4)
              << stats.p_quiet_arrest << " (" << stats.quiet_arrests << " / " << stats.total_runs
              << ", mean steps: " << std::setprecision(2) << stats.avg_steps_quiet_arrest << ")\n";
    std::cout << std::left << std::setw(32) << "  T_max Horizon Censored:" << std::fixed << std::setprecision(4)
              << stats.p_horizon_censored << " (" << stats.horizon_censored << " / " << stats.total_runs << ")\n";
    std::cout << std::left << std::setw(32) << "  Absorbing Extinction (N3=0):" << std::fixed << std::setprecision(4)
              << (static_cast<double>(stats.extinct_runs) / stats.total_runs) << " (" << stats.extinct_runs << " / " << stats.total_runs
              << ", mean steps: " << std::setprecision(2) << stats.avg_steps_extinct << ")\n";
    std::cout << std::left << std::setw(32) << "Mean 3-Cycle Count <N3>:" << std::fixed << std::setprecision(4)
              << stats.mean_n3 << " +/- " << stats.std_n3 << " (Median: " << stats.median_n3 << ")\n";
    std::cout << std::left << std::setw(32) << "Mean Cycle Density <rho>:" << std::fixed << std::setprecision(4)
              << stats.mean_rho3 << " +/- " << stats.std_rho3 << " (Median: " << stats.median_rho3 << ")\n";
    std::cout << std::left << std::setw(32) << "Fano Factor (Var / Mean):" << std::fixed << std::setprecision(4)
              << stats.fano_factor << " (Overdispersed > 1.0)\n";
    std::cout << std::left << std::setw(32) << "Fisher-Pearson Skewness:" << std::fixed << std::setprecision(4)
              << stats.skewness << " (Positive Tail Asymmetry)\n";
    std::cout << "--------------------------------------------------------------------------------\n";
    std::cout << "[Conditioned Active QSD Ensembles (N3 > 0)]\n";
    std::cout << std::left << std::setw(32) << "  Active QSD Mean <N3>_QSD:" << std::fixed << std::setprecision(4)
              << stats.mean_n3_qsd << " (Median: " << stats.median_n3_qsd << ")\n";
    std::cout << std::left << std::setw(32) << "  Active QSD Mean <rho>_QSD:" << std::fixed << std::setprecision(4)
              << stats.mean_rho3_qsd << " (Median: " << stats.median_rho3_qsd << ")\n";
    std::cout << std::left << std::setw(32) << "  Mean Trajectory Duration:" << std::fixed << std::setprecision(2)
              << stats.avg_steps << " ticks\n";
    std::cout << "================================================================================\n";

    if (!csv_path.empty()) {
        std::ofstream out(csv_path);
        if (out.is_open()) {
            out << "# QBD Vacuum Phase C++20 Simulation Data\n";
            out << "# N=" << N << " runs=" << runs << " mu=" << mu << " lambda=" << lam << " seed=" << seed << "\n";
            out << "seed,n3_final,steps,rho3_final,survived,halted_quiet,exit_reason\n";
            for (const auto& r : results) {
                const char* reason = r.survived ? (r.halted_quiet ? "tau_k_arrest" : "tmax_censored") : "extinct";
                out << r.seed << "," << r.n3_final << "," << r.steps << "," << std::fixed << std::setprecision(6)
                    << r.rho3_final << "," << (r.survived ? 1 : 0) << "," << (r.halted_quiet ? 1 : 0) << "," << reason << "\n";
            }
            std::cout << "Saved trajectory records to: " << csv_path << "\n";
        } else {
            std::cerr << "Warning: Could not open output CSV path: " << csv_path << "\n";
        }
    }

    return 0;
}
