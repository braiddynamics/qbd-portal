// Harness around the paper engine. Does not modify code/cpp/vacuum_phase_engine.cpp.
// --parity dumps a short trajectory from the real tick.
// --bulk runs unstopped (K = infinity) multi-seed evolution and logs graph fluxes.
#define main qbd_paper_main
#include "../../code/cpp/vacuum_phase_engine.cpp"
#undef main

#include <atomic>
#include <mutex>

#ifdef _WIN32
#include <io.h>
#define QBD_STDOUT_TTY() (_isatty(_fileno(stdout)) != 0)
#else
#include <unistd.h>
#define QBD_STDOUT_TTY() (isatty(STDOUT_FILENO) != 0)
#endif

struct TickFlux {
    bool active = false;
    int adds = 0;
    int dels = 0;
    int n3_before = 0;
    int n3_after = 0;
    int sites = 0;
    int edges = 0;
    double mean_cycle_stress = 0;
};

int count_edges(const DiGraph& G) {
    int n = 0;
    for (int u = 0; u < G.n; ++u) n += static_cast<int>(G.succ[u].size());
    return n;
}

// Same control flow as execute_parallel_tick, plus edge-event counts.
TickFlux instrumented_tick(DiGraph& G, double mu, double lam, int L_cut, TraversalScratchpad& scratch,
                           std::mt19937_64& rng, std::uniform_real_distribution<double>& dist) {
    auto cycles = find_all_3_cycles(G);
    int n3_before = static_cast<int>(cycles.size());
    int edges = count_edges(G);
    auto legal_additions = find_legal_addition_sites(G, L_cut, scratch);
    if (legal_additions.empty() && cycles.empty()) {
        TickFlux empty;
        empty.n3_before = n3_before;
        empty.n3_after = n3_before;
        empty.edges = edges;
        return empty;
    }

    std::vector<int> stress_map(G.n, 0);
    for (const auto& c : cycles) {
        stress_map[c.u]++;
        stress_map[c.v]++;
        stress_map[c.w]++;
    }
    double mean_s = 0.0;
    if (!cycles.empty()) {
        double sum = 0.0;
        for (const auto& c : cycles) {
            sum += std::max(0, stress_map[c.u] + stress_map[c.v] + stress_map[c.w] - 1);
        }
        mean_s = sum / static_cast<double>(cycles.size());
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

    int removed = 0;
    for (const auto& [u, v] : D) {
        if (G.has_edge(u, v)) {
            G.remove_edge(u, v);
            ++removed;
        }
    }

    int n3_after = static_cast<int>(find_all_3_cycles(G).size());
    bool active = !(added_count == 0 && D.empty());
    TickFlux out;
    out.active = active;
    out.adds = static_cast<int>(added_count);
    out.dels = removed;
    out.n3_before = n3_before;
    out.n3_after = n3_after;
    out.sites = static_cast<int>(legal_additions.size());
    out.edges = edges;
    out.mean_cycle_stress = mean_s;
    return out;
}

DiGraph make_cubic(int N) {
    // Out-degree 3 circulant. Offsets {1,2,4} have no directed 3-cycle on N>12,
    // and every vertex has a successor, so there is no leaf sink.
    DiGraph G(N);
    const int offsets[3] = {1, 2, 4};
    for (int u = 0; u < N; ++u) {
        for (int off : offsets) G.add_edge(u, (u + off) % N, 0);
    }
    return G;
}

std::vector<std::tuple<int, int, int>> edge_list(const DiGraph& G) {
    std::vector<std::tuple<int, int, int>> edges;
    for (int u = 0; u < G.n; ++u) {
        for (const auto& e : G.succ[u]) edges.push_back({u, e.target, e.H});
    }
    std::sort(edges.begin(), edges.end());
    return edges;
}

bool same_edges(const DiGraph& A, const DiGraph& B) {
    return edge_list(A) == edge_list(B);
}

int verify_instrumented_matches_paper(int N, int steps, uint64_t seed, double mu, double lam) {
    DiGraph paper = generate_bethe_fragment(N);
    inject_seed_defect(paper);
    DiGraph twin = paper;
    TraversalScratchpad scratch_a;
    TraversalScratchpad scratch_b;
    std::mt19937_64 rng_a(seed);
    std::mt19937_64 rng_b(seed);
    std::uniform_real_distribution<double> dist(0.0, 1.0);
    int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(N))) + 3);
    for (int step = 0; step < steps; ++step) {
        execute_parallel_tick(paper, mu, lam, L_cut, scratch_a, rng_a, dist);
        instrumented_tick(twin, mu, lam, L_cut, scratch_b, rng_b, dist);
        if (!same_edges(paper, twin)) return step + 1;
    }
    return 0;
}

int place_cycles(DiGraph& G, int target_n3) {
    struct Cand { int u, v, w; };
    std::vector<Cand> cands;
    for (int v = 0; v < G.n; ++v) {
        for (const auto& e_vw : G.succ[v]) {
            int w = e_vw.target;
            for (const auto& e_wu : G.succ[w]) {
                int u = e_wu.target;
                if (v != u && !G.has_edge(u, v)) cands.push_back({u, v, w});
            }
        }
    }
    std::sort(cands.begin(), cands.end(), [](const Cand& a, const Cand& b) {
        if (a.u != b.u) return a.u < b.u;
        if (a.v != b.v) return a.v < b.v;
        return a.w < b.w;
    });
    std::vector<char> used(G.n, 0);
    int n3 = static_cast<int>(find_all_3_cycles(G).size());
    auto new_cycles = [&](int u, int v) {
        int created = 0;
        for (const auto& edge : G.succ[v]) {
            if (G.has_edge(edge.target, u)) ++created;
        }
        return created;
    };
    auto attempt = [&](bool respect_used) {
        for (const auto& c : cands) {
            if (n3 >= target_n3) return;
            if (G.has_edge(c.u, c.v)) continue;
            if (respect_used && (used[c.u] || used[c.v] || used[c.w])) continue;
            int created = new_cycles(c.u, c.v);
            if (created <= 0) continue;
            G.add_edge(c.u, c.v, 1);
            used[c.u] = used[c.v] = used[c.w] = 1;
            n3 += created;
        }
    };
    attempt(true);
    if (n3 < target_n3) attempt(false);
    return n3;
}

int node_coverage(const DiGraph& G) {
    auto cycles = find_all_3_cycles(G);
    std::vector<char> seen(G.n, 0);
    int count = 0;
    for (const auto& c : cycles) {
        for (int node : {c.u, c.v, c.w}) {
            if (!seen[node]) {
                seen[node] = 1;
                ++count;
            }
        }
    }
    return count;
}

std::string format_hms(double seconds) {
    if (!(seconds >= 0.0) || !std::isfinite(seconds)) return "--:--:--";
    long long s = static_cast<long long>(seconds + 0.5);
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%02lld:%02lld:%02lld", s / 3600, (s % 3600) / 60, s % 60);
    return buf;
}

void run_parity(int N, int steps, uint64_t seed, double mu, double lam, const std::string& path) {
    int mismatch = verify_instrumented_matches_paper(N, steps, seed, mu, lam);
    DiGraph G = generate_bethe_fragment(N);
    inject_seed_defect(G);
    int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(G.n))) + 3);
    TraversalScratchpad scratch;
    auto cycles = find_all_3_cycles(G);
    auto sites = find_legal_addition_sites(G, L_cut, scratch);

    std::ofstream out(path);
    out << "INSTRUMENTED_MISMATCH " << mismatch << "\n";
    out << "N " << G.n << "\n";
    out << "EDGES " << edge_list(G).size() << "\n";
    for (auto [u, v, h] : edge_list(G)) out << u << " " << v << " " << h << "\n";
    out << "CYCLES " << cycles.size() << "\n";
    for (const auto& c : cycles) out << c.u << " " << c.v << " " << c.w << "\n";
    out << "SITES " << sites.size() << "\n";
    for (const auto& s : sites) {
        int stress_placeholder = 0;
        (void)stress_placeholder;
        out << s.u << " " << s.v << " " << s.H_new << " " << s.node_v << " " << s.node_w << " " << s.node_u << "\n";
    }

    std::mt19937_64 rng(seed);
    std::uniform_real_distribution<double> dist(0.0, 1.0);
    out << "TICKS " << steps << "\n";
    for (int step = 0; step < steps; ++step) {
        execute_parallel_tick(G, mu, lam, L_cut, scratch, rng, dist);
        auto edges = edge_list(G);
        int n3 = static_cast<int>(find_all_3_cycles(G).size());
        out << "TICK " << (step + 1) << " " << n3 << " " << edges.size() << "\n";
        for (auto [u, v, h] : edges) out << u << " " << v << " " << h << "\n";
    }
}

struct RunRow {
    int N = 0;
    std::string arm;
    int seed = 0;
    int n3_initial = 0;
    double rho_initial = 0;
    int n3_final = 0;
    double rho_final = 0;
    double rho_max = 0;
    int coverage_final = 0;
    int extinct_tick = -1;
    int steps = 0;
};

struct FluxBin {
    double sum_jin = 0;
    double sum_jout = 0;
    double sum_net = 0;
    double sum_stress = 0;
    int count = 0;
};

int run_bulk(const std::vector<int>& sizes, int runs, int steps, double mu, double lam, double rho_above,
             double rho_below, uint64_t seed, int threads, const std::string& traj_csv, const std::string& flux_csv) {
    int check_N = sizes.empty() ? 40 : sizes.front();
    int mismatch = verify_instrumented_matches_paper(check_N, std::min(steps, 30), seed, mu, lam);
    if (mismatch != 0) {
        std::cerr << "Instrumented tick diverged from the paper tick at step " << mismatch << ". Bulk aborted.\n";
        return 1;
    }
    std::cout << "Instrumented tick matches execute_parallel_tick for " << std::min(steps, 30)
              << " ticks on N=" << check_N << ".\n" << std::flush;

    struct Job { int N; std::string arm; double target_rho; int index; uint64_t job_seed; };
    std::vector<Job> jobs;
    for (int N : sizes) {
        for (int i = 0; i < runs; ++i) {
            jobs.push_back({N, "above", rho_above, i, seed + static_cast<uint64_t>(N) * 1000003ull + static_cast<uint64_t>(i)});
            jobs.push_back({N, "below", rho_below, i, seed + 5000003ull + static_cast<uint64_t>(N) * 1000003ull + static_cast<uint64_t>(i)});
        }
    }

    if (threads <= 0) threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));
    std::atomic<int> done{0};
    std::atomic<long long> ticks{0};
    std::vector<RunRow> rows(jobs.size());
    std::mutex bin_mu;
    std::map<int, FluxBin> bins;
    auto wall0 = std::chrono::steady_clock::now();
    const bool tty = QBD_STDOUT_TTY();
    std::atomic<bool> stop{false};

    std::thread reporter([&]() {
        int last_len = 0;
        long long prev_ticks = 0;
        auto prev = std::chrono::steady_clock::now();
        while (!stop.load()) {
            std::this_thread::sleep_for(std::chrono::milliseconds(tty ? 250 : 1000));
            int finished = done.load();
            long long now_ticks = ticks.load();
            auto now = std::chrono::steady_clock::now();
            double dt = std::chrono::duration<double>(now - prev).count();
            double rate = dt >= 0.05 ? (now_ticks - prev_ticks) / dt : 0.0;
            bool waiting = dt >= 0.05 && now_ticks == prev_ticks && finished < static_cast<int>(jobs.size());
            prev_ticks = now_ticks;
            prev = now;
            double elapsed = std::chrono::duration<double>(now - wall0).count();
            double eta = finished > 0 ? elapsed * (static_cast<double>(jobs.size() - finished) / finished) : -1.0;
            int pct = static_cast<int>(100.0 * finished / std::max<size_t>(1, jobs.size()));
            const int width = 18;
            int filled = pct * width / 100;
            std::string bar = "[";
            for (int i = 0; i < width; ++i) {
                if (filled >= width || i < filled) bar.push_back('=');
                else if (i == filled) bar.push_back('>');
                else bar.push_back(' ');
            }
            bar.push_back(']');
            char line[256];
            std::snprintf(line, sizeof(line),
                "bulk %3d/%-3zu %s %3d%%  el %s  eta %s  %6.0f tick/s%s",
                finished, jobs.size(), bar.c_str(), pct, format_hms(elapsed).c_str(), format_hms(eta).c_str(),
                rate, waiting ? "  WAIT" : "");
            std::string text(line);
            if (static_cast<int>(text.size()) < last_len) text.append(last_len - text.size(), ' ');
            last_len = static_cast<int>(text.size());
            if (tty) std::cout << "\r" << text << std::flush;
            else std::cout << text << "\n" << std::flush;
        }
    });

    std::atomic<int> cursor{0};
    std::vector<std::thread> pool;
    int workers = std::min(threads, static_cast<int>(jobs.size()));
    for (int t = 0; t < workers; ++t) {
        pool.emplace_back([&]() {
            const double bin_width = 0.02;
            while (true) {
                int job_i = cursor.fetch_add(1);
                if (job_i >= static_cast<int>(jobs.size())) return;
                const Job& job = jobs[job_i];
                DiGraph G = generate_bethe_fragment(job.N);
                int target = std::max(1, static_cast<int>(std::ceil(job.target_rho * job.N)));
                int n3_0 = place_cycles(G, target);
                double rho0 = static_cast<double>(n3_0) / job.N;
                TraversalScratchpad scratch;
                std::mt19937_64 rng(job.job_seed);
                std::uniform_real_distribution<double> dist(0.0, 1.0);
                int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(job.N))) + 3);
                double rho_max = rho0;
                int extinct_tick = -1;
                int n3 = n3_0;
                std::map<int, FluxBin> local;
                for (int step = 0; step < steps; ++step) {
                    double rho = static_cast<double>(n3) / job.N;
                    TickFlux flux = instrumented_tick(G, mu, lam, L_cut, scratch, rng, dist);
                    ticks.fetch_add(1, std::memory_order_relaxed);
                    n3 = flux.n3_after;
                    rho_max = std::max(rho_max, static_cast<double>(n3) / job.N);
                    if (n3 == 0 && extinct_tick < 0) extinct_tick = step + 1;
                    int bin = static_cast<int>(std::floor(rho / bin_width));
                    if (bin < 0) bin = 0;
                    if (bin > 100) bin = 100;
                    auto& slot = local[bin];
                    slot.sum_jin += static_cast<double>(flux.adds) / job.N;
                    slot.sum_jout += static_cast<double>(flux.dels) / job.N;
                    slot.sum_net += static_cast<double>(flux.n3_after - flux.n3_before) / job.N;
                    slot.count += 1;
                }
                {
                    std::lock_guard<std::mutex> lock(bin_mu);
                    for (const auto& [bin, slot] : local) {
                        auto& dest = bins[bin];
                        dest.sum_jin += slot.sum_jin;
                        dest.sum_jout += slot.sum_jout;
                        dest.sum_net += slot.sum_net;
                        dest.sum_stress += slot.sum_stress;
                        dest.count += slot.count;
                    }
                }
                rows[job_i] = RunRow{
                    job.N, job.arm, static_cast<int>(job.job_seed), n3_0, rho0, n3,
                    static_cast<double>(n3) / job.N, rho_max, node_coverage(G), extinct_tick, steps};
                done.fetch_add(1);
            }
        });
    }
    for (auto& worker : pool) worker.join();
    stop.store(true);
    reporter.join();
    if (tty) std::cout << "\n";

    std::ofstream traj(traj_csv);
    traj << "N,arm,seed,n3_initial,rho_initial,n3_final,rho_final,rho_max,coverage_final,extinct_tick,steps\n";
    for (const auto& row : rows) {
        traj << row.N << "," << row.arm << "," << row.seed << "," << row.n3_initial << ","
             << row.rho_initial << "," << row.n3_final << "," << row.rho_final << ","
             << row.rho_max << "," << row.coverage_final << "," << row.extinct_tick << "," << row.steps << "\n";
    }

    const double lambda_vac = std::ldexp(1.0, -6);
    std::ofstream flux(flux_csv);
    flux << "rho_lo,rho_mid,count,jin_graph,jout_graph,net_graph,jin_formula,jout_formula\n";
    std::cout << "\nFlux bins (edge events per node per tick) versus the master-equation closure\n";
    std::cout << "  rho     n      J_in graph   J_in formula   J_out graph   J_out formula\n";
    for (const auto& [bin, slot] : bins) {
        if (slot.count == 0) continue;
        double rho = (bin + 0.5) * 0.02;
        double jin = slot.sum_jin / slot.count;
        double jout = slot.sum_jout / slot.count;
        double net = slot.sum_net / slot.count;
        double jin_f = (lambda_vac + 9.0 * rho * rho) * std::exp(-6.0 * mu * rho);
        double jout_f = 0.5 * rho + 3.0 * lam * rho * rho;
        flux << (bin * 0.02) << "," << rho << "," << slot.count << "," << jin << "," << jout << ","
             << net << "," << jin_f << "," << jout_f << "\n";
        if (slot.count >= 20) {
            std::cout << std::fixed << std::setprecision(3)
                      << "  " << rho << "  " << std::setw(6) << slot.count
                      << std::setprecision(5)
                      << "   " << jin << "       " << jin_f
                      << "      " << jout << "        " << jout_f << "\n";
        }
    }

    std::cout << "\nArm summary\n";
    std::map<std::pair<int, std::string>, std::vector<const RunRow*>> grouped;
    for (const auto& row : rows) grouped[{row.N, row.arm}].push_back(&row);
    for (const auto& [key, group] : grouped) {
        double mean_final = 0, mean_init = 0, mean_cover = 0;
        int extinct = 0;
        for (const RunRow* row : group) {
            mean_final += row->rho_final;
            mean_init += row->rho_initial;
            mean_cover += static_cast<double>(row->coverage_final) / row->N;
            if (row->n3_final == 0) ++extinct;
        }
        double n = static_cast<double>(group.size());
        std::cout << std::fixed << std::setprecision(3)
                  << "  N=" << key.first << "  " << key.second
                  << "  runs " << group.size()
                  << "  rho_init " << (mean_init / n)
                  << "  rho_final " << (mean_final / n)
                  << "  coverage " << (mean_cover / n)
                  << "  extinct " << extinct << "/" << group.size() << "\n";
    }
    std::cout << "trajectories: " << traj_csv << "\n";
    std::cout << "flux:         " << flux_csv << "\n";
    return 0;
}

struct TraceRow {
    int tick;
    int n3;
    int edges;
    int sites;
    int adds;
    int dels;
    double stress;
};

void print_trace_verdict(const std::vector<TraceRow>& rows, uint64_t seed) {
    if (rows.empty()) return;
    int peak_i = 0;
    for (int i = 1; i < static_cast<int>(rows.size()); ++i) {
        if (rows[i].n3 > rows[peak_i].n3) peak_i = i;
    }
    const TraceRow& peak = rows[peak_i];
    int open_del = 0;
    int sites_dead = 0;
    int window = 0;
    int extinct_i = -1;
    for (int i = peak_i; i < static_cast<int>(rows.size()); ++i) {
        if (rows[i].n3 == 0) {
            extinct_i = i;
            break;
        }
        ++window;
        if (rows[i].sites == 0) ++sites_dead;
        else if (rows[i].dels > rows[i].adds) ++open_del;
    }
    std::cout << "  trace seed " << seed
              << "  peak tick " << peak.tick
              << "  N3 " << peak.n3
              << "  sites " << peak.sites
              << "  adds " << peak.adds
              << "  dels " << peak.dels
              << "  mean_cycle_stress " << std::fixed << std::setprecision(2) << peak.stress << "\n";
    if (extinct_i >= 0) {
        std::cout << "    extinct at tick " << rows[extinct_i].tick
                  << "  collapse ticks " << window
                  << "  open-and-deletions-ahead " << open_del
                  << "  sites-already-zero " << sites_dead << "\n";
    } else {
        std::cout << "    still alive at tick " << rows.back().tick
                  << "  N3 " << rows.back().n3 << "  sites " << rows.back().sites << "\n";
    }
}

int run_diagnose(double mu, double lam, double rho_above, uint64_t seed, int threads,
                 const std::string& outdir) {
    int mismatch = verify_instrumented_matches_paper(80, 20, seed, mu, lam);
    if (mismatch != 0) {
        std::cerr << "Instrumented tick diverged from the paper tick at step " << mismatch << ".\n";
        return 1;
    }
    std::cout << "Death-mechanism trace and boundary test. Paper tick matched the twin on N=80.\n";
    std::cout << "Above rho_c=" << rho_above << "  mu=" << mu << "  lambda=" << lam << "\n" << std::flush;

    struct Job {
        std::string name;
        std::string substrate;
        int N;
        int steps;
        uint64_t job_seed;
        bool trace;
    };
    std::vector<Job> jobs;
    for (int i = 0; i < 3; ++i) {
        jobs.push_back({"trace", "bethe", 160, 200, seed + 160000487ull + static_cast<uint64_t>(i), true});
    }
    for (int i = 0; i < 4; ++i) {
        jobs.push_back({"size", "bethe", 1000, 400, seed + 9000000ull + static_cast<uint64_t>(i), false});
    }
    for (int i = 0; i < 6; ++i) {
        jobs.push_back({"boundary", "cubic", 160, 400, seed + 7000000ull + static_cast<uint64_t>(i), false});
    }

    if (threads <= 0) threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));
    std::atomic<int> done{0};
    std::atomic<long long> ticks_done{0};
    std::atomic<bool> stop{false};
    auto wall0 = std::chrono::steady_clock::now();
    const bool tty = QBD_STDOUT_TTY();
    std::mutex io_mu;
    struct Outcome {
        std::string name;
        std::string substrate;
        int N;
        uint64_t job_seed;
        int n3_initial;
        double rho_initial;
        int n3_final;
        double rho_max;
        int extinct_tick;
        int steps;
        std::vector<TraceRow> trace;
    };
    std::vector<Outcome> outcomes(jobs.size());
    std::mutex bin_mu;
    std::map<int, FluxBin> bins;

    std::thread reporter([&]() {
        int last_len = 0;
        long long prev_ticks = 0;
        auto prev = std::chrono::steady_clock::now();
        while (!stop.load()) {
            std::this_thread::sleep_for(std::chrono::milliseconds(tty ? 250 : 1000));
            int finished = done.load();
            long long now_ticks = ticks_done.load();
            auto now = std::chrono::steady_clock::now();
            double dt = std::chrono::duration<double>(now - prev).count();
            double rate = dt >= 0.05 ? static_cast<double>(now_ticks - prev_ticks) / dt : 0.0;
            bool waiting = dt >= 0.05 && now_ticks == prev_ticks && finished < static_cast<int>(jobs.size());
            prev_ticks = now_ticks;
            prev = now;
            double elapsed = std::chrono::duration<double>(now - wall0).count();
            double eta = finished > 0 ? elapsed * (static_cast<double>(jobs.size() - finished) / finished) : -1.0;
            int pct = static_cast<int>(100.0 * finished / std::max<size_t>(1, jobs.size()));
            const int width = 18;
            int filled = pct * width / 100;
            std::string bar = "[";
            for (int i = 0; i < width; ++i) {
                if (filled >= width || i < filled) bar.push_back('=');
                else if (i == filled) bar.push_back('>');
                else bar.push_back(' ');
            }
            bar.push_back(']');
            char line[320];
            std::snprintf(line, sizeof(line),
                "diagnose %2d/%-2zu %s %3d%%  el %s  eta %s  %6.0f tick/s%s",
                finished, jobs.size(), bar.c_str(), pct, format_hms(elapsed).c_str(),
                format_hms(eta).c_str(), rate, waiting ? "  WAIT" : "");
            std::string text(line);
            if (static_cast<int>(text.size()) < last_len) text.append(static_cast<size_t>(last_len - text.size()), ' ');
            last_len = static_cast<int>(text.size());
            if (tty) std::cout << "\r" << text << std::flush;
            else std::cout << text << "\n" << std::flush;
        }
    });

    std::atomic<int> cursor{0};
    int workers = std::min(threads, static_cast<int>(jobs.size()));
    std::vector<std::thread> pool;
    for (int t = 0; t < workers; ++t) {
        pool.emplace_back([&]() {
            while (true) {
                int job_i = cursor.fetch_add(1);
                if (job_i >= static_cast<int>(jobs.size())) return;
                const Job& job = jobs[job_i];
                DiGraph G = job.substrate == "cubic" ? make_cubic(job.N) : generate_bethe_fragment(job.N);
                int target = std::max(1, static_cast<int>(std::ceil(rho_above * job.N)));
                int n3_0 = place_cycles(G, target);
                TraversalScratchpad scratch;
                std::mt19937_64 rng(job.job_seed);
                std::uniform_real_distribution<double> dist(0.0, 1.0);
                int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(job.N))) + 3);
                int n3 = n3_0;
                double rho_max = static_cast<double>(n3_0) / job.N;
                int extinct_tick = -1;
                std::vector<TraceRow> trace;
                std::map<int, FluxBin> local;
                for (int step = 0; step < job.steps; ++step) {
                    double rho = static_cast<double>(n3) / job.N;
                    TickFlux flux = instrumented_tick(G, mu, lam, L_cut, scratch, rng, dist);
                    ticks_done.fetch_add(1, std::memory_order_relaxed);
                    if (job.trace) {
                        trace.push_back({step + 1, flux.n3_before, flux.edges, flux.sites, flux.adds, flux.dels, flux.mean_cycle_stress});
                    }
                    if (flux.n3_before > 0) {
                        int bin = static_cast<int>(std::floor(rho / 0.02));
                        if (bin < 0) bin = 0;
                        if (bin > 100) bin = 100;
                        auto& slot = local[bin];
                        slot.sum_jin += static_cast<double>(flux.adds) / job.N;
                        slot.sum_jout += static_cast<double>(flux.dels) / job.N;
                        slot.sum_net += static_cast<double>(flux.n3_after - flux.n3_before) / job.N;
                        slot.sum_stress += flux.mean_cycle_stress;
                        slot.count += 1;
                    }
                    n3 = flux.n3_after;
                    rho_max = std::max(rho_max, static_cast<double>(n3) / job.N);
                    if (n3 == 0 && extinct_tick < 0) extinct_tick = step + 1;
                }
                {
                    std::lock_guard<std::mutex> lock(bin_mu);
                    for (const auto& [bin, slot] : local) {
                        auto& dest = bins[bin];
                        dest.sum_jin += slot.sum_jin;
                        dest.sum_jout += slot.sum_jout;
                        dest.sum_net += slot.sum_net;
                        dest.sum_stress += slot.sum_stress;
                        dest.count += slot.count;
                    }
                }
                outcomes[job_i] = Outcome{
                    job.name, job.substrate, job.N, job.job_seed, n3_0,
                    static_cast<double>(n3_0) / job.N, n3, rho_max, extinct_tick, job.steps, std::move(trace)};
                done.fetch_add(1);
            }
        });
    }
    for (auto& worker : pool) worker.join();
    stop.store(true);
    reporter.join();
    if (tty) std::cout << "\n";

    std::string trace_dir = outdir;
    for (const auto& outcome : outcomes) {
        if (outcome.trace.empty()) continue;
        std::ostringstream name;
        name << trace_dir << "/death_trace_N" << outcome.N << "_seed" << outcome.job_seed << ".csv";
        std::ofstream out(name.str());
        out << "tick,N3,edges,legal_add_sites,accepted_adds,accepted_dels,mean_cycle_stress\n";
        for (const auto& row : outcome.trace) {
            out << row.tick << "," << row.n3 << "," << row.edges << "," << row.sites << ","
                << row.adds << "," << row.dels << "," << row.stress << "\n";
        }
        print_trace_verdict(outcome.trace, outcome.job_seed);
        std::cout << "    log " << name.str() << "\n";
    }

    std::cout << "\nBoundary and size, unstopped, seeded above rho_c\n";
    for (const auto& outcome : outcomes) {
        if (outcome.name == "trace") continue;
        std::cout << std::fixed << std::setprecision(3)
                  << "  " << outcome.substrate << " N=" << outcome.N
                  << "  rho_init " << outcome.rho_initial
                  << "  rho_max " << outcome.rho_max
                  << "  rho_final " << (static_cast<double>(outcome.n3_final) / outcome.N)
                  << "  extinct_tick " << outcome.extinct_tick << "\n";
    }

    std::cout << "\nLive-bin fluxes. J_out compared with D0 and with D0*exp(-6*mu*rho).\n";
    std::cout << "  rho     n     s_c     J_in     J_out      D0       D_damped\n";
    std::string flux_path = outdir + "/diagnose_flux.csv";
    std::ofstream flux(flux_path);
    flux << "rho_mid,count,mean_cycle_stress,jin_graph,jout_graph,D0,D_damped\n";
    for (const auto& [bin, slot] : bins) {
        if (slot.count < 15) continue;
        double rho = (bin + 0.5) * 0.02;
        double jin = slot.sum_jin / slot.count;
        double jout = slot.sum_jout / slot.count;
        double s_c = slot.sum_stress / slot.count;
        double d0 = 0.5 * rho * (1.0 + 6.0 * lam * rho);
        double damped = d0 * std::exp(-6.0 * mu * rho);
        flux << rho << "," << slot.count << "," << s_c << "," << jin << "," << jout << "," << d0 << "," << damped << "\n";
        std::cout << std::fixed << std::setprecision(3)
                  << "  " << rho << "  " << std::setw(5) << slot.count
                  << std::setprecision(2) << "   " << s_c
                  << std::setprecision(4) << "   " << jin << "   " << jout
                  << "   " << d0 << "   " << damped;
        if (std::fabs(rho - 0.17) < 0.011) std::cout << "   <-- rho~0.17";
        std::cout << "\n";
    }
    std::cout << "flux: " << flux_path << "\n";
    return 0;
}

int main(int argc, char** argv) {
    std::string mode = argc > 1 ? argv[1] : "";
    double mu = DEFAULT_MU_0;
    double lam = DEFAULT_LAMBDA_0;
    if (mode == "--parity") {
        int N = 24, steps = 10;
        uint64_t seed = 7;
        std::string path = "parity_cpp.txt";
        for (int i = 2; i < argc; ++i) {
            std::string arg = argv[i];
            auto need = [&]() { return argv[++i]; };
            if (arg == "--nodes") N = std::stoi(need());
            else if (arg == "--steps") steps = std::stoi(need());
            else if (arg == "--seed") seed = std::stoull(need());
            else if (arg == "--mu") mu = std::stod(need());
            else if (arg == "--lambda") lam = std::stod(need());
            else if (arg == "--out") path = need();
        }
        run_parity(N, steps, seed, mu, lam, path);
        return 0;
    }
    if (mode == "--diagnose") {
        double rho_above = 0.16;
        uint64_t seed = 7;
        int threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));
        std::string outdir = "outputs";
        for (int i = 2; i < argc; ++i) {
            std::string arg = argv[i];
            auto need = [&]() { return argv[++i]; };
            if (arg == "--rho-above") rho_above = std::stod(need());
            else if (arg == "--seed") seed = std::stoull(need());
            else if (arg == "--threads") threads = std::stoi(need());
            else if (arg == "--mu") mu = std::stod(need());
            else if (arg == "--lambda") lam = std::stod(need());
            else if (arg == "--outdir") outdir = need();
        }
        return run_diagnose(mu, lam, rho_above, seed, threads, outdir);
    }
    if (mode == "--bulk") {
        std::vector<int> sizes = {80, 160};
        int runs = 8;
        int steps = 800;
        double rho_above = 0.16;
        double rho_below = 0.08;
        uint64_t seed = 7;
        int threads = static_cast<int>(std::max(1u, std::thread::hardware_concurrency()));
        std::string traj = "bulk_traj.csv";
        std::string flux = "bulk_flux.csv";
        for (int i = 2; i < argc; ++i) {
            std::string arg = argv[i];
            auto need = [&]() { return argv[++i]; };
            if (arg == "--sizes") {
                sizes.clear();
                std::stringstream ss(need());
                std::string item;
                while (std::getline(ss, item, ',')) sizes.push_back(std::stoi(item));
            } else if (arg == "--runs") runs = std::stoi(need());
            else if (arg == "--steps") steps = std::stoi(need());
            else if (arg == "--rho-above") rho_above = std::stod(need());
            else if (arg == "--rho-below") rho_below = std::stod(need());
            else if (arg == "--seed") seed = std::stoull(need());
            else if (arg == "--threads") threads = std::stoi(need());
            else if (arg == "--mu") mu = std::stod(need());
            else if (arg == "--lambda") lam = std::stod(need());
            else if (arg == "--traj") traj = need();
            else if (arg == "--flux") flux = need();
        }
        std::cout << "Unstopped K=infinity multi-seed test of section 5.3.4\n";
        std::cout << "Paper tick used for the parity gate. Fluxes come from a twin that matched it.\n";
        std::cout << "rho_c = 0.130   above " << rho_above << "   below " << rho_below
                  << "   steps " << steps << "   runs/arm " << runs << "\n" << std::flush;
        return run_bulk(sizes, runs, steps, mu, lam, rho_above, rho_below, seed, threads, traj, flux);
    }
    std::cerr << "Usage: engine_claim --parity | --bulk\n";
    return 1;
}
