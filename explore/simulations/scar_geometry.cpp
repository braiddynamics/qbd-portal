// Frozen-scar footprint. Uses the paper tick; does not modify code/cpp.
// Dumps clean, mid-burst, and frozen N=160 graphs, then embeds each scar
// in a clean N=640 Bethe and ignites an adjacent halo.
#define main qbd_paper_main
#include "../../code/cpp/vacuum_phase_engine.cpp"
#undef main

#include <fstream>
#include <filesystem>
#include <functional>
#include <set>

#ifdef _WIN32
#include <io.h>
#define QBD_STDOUT_TTY() (_isatty(_fileno(stdout)) != 0)
#else
#include <unistd.h>
#define QBD_STDOUT_TTY() (isatty(STDOUT_FILENO) != 0)
#endif

std::string format_hms(double seconds) {
    if (seconds < 0) return "--:--:--";
    int s = static_cast<int>(seconds + 0.5);
    int h = s / 3600;
    int m = (s % 3600) / 60;
    s %= 60;
    char buf[16];
    std::snprintf(buf, sizeof(buf), "%02d:%02d:%02d", h, m, s);
    return buf;
}

struct EdgeRec { int u, v, h; };

std::vector<EdgeRec> edge_recs(const DiGraph& G) {
    std::vector<EdgeRec> out;
    for (int u = 0; u < G.n; ++u) {
        for (const auto& e : G.succ[u]) out.push_back({u, e.target, e.H});
    }
    return out;
}

void write_graph(const std::string& path, const DiGraph& G, int tick, int n3) {
    std::ofstream out(path);
    out << "N " << G.n << "\n";
    out << "tick " << tick << "\n";
    out << "n3 " << n3 << "\n";
    out << "edges " << edge_recs(G).size() << "\n";
    for (auto [u, v, h] : edge_recs(G)) out << u << " " << v << " " << h << "\n";
}

int count_n3(const DiGraph& G) {
    return static_cast<int>(find_all_3_cycles(G).size());
}

int count_core_n3(const DiGraph& G, int core) {
    int n = 0;
    for (const auto& c : find_all_3_cycles(G)) {
        if (c.u < core && c.v < core && c.w < core) ++n;
    }
    return n;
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
    int n3 = count_n3(G);
    auto created_by = [&](int u, int v) {
        int created = 0;
        for (const auto& edge : G.succ[v]) if (G.has_edge(edge.target, u)) ++created;
        return created;
    };
    auto attempt = [&](bool respect_used) {
        for (const auto& c : cands) {
            if (n3 >= target_n3) return;
            if (G.has_edge(c.u, c.v)) continue;
            if (respect_used && (used[c.u] || used[c.v] || used[c.w])) continue;
            int created = created_by(c.u, c.v);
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

int place_cycles_where(DiGraph& G, int target_n3, const std::function<bool(int, int, int)>& admit) {
    struct Cand { int u, v, w; };
    std::vector<Cand> cands;
    for (int v = 0; v < G.n; ++v) {
        for (const auto& e_vw : G.succ[v]) {
            int w = e_vw.target;
            for (const auto& e_wu : G.succ[w]) {
                int u = e_wu.target;
                if (v != u && !G.has_edge(u, v) && admit(u, v, w)) cands.push_back({u, v, w});
            }
        }
    }
    std::sort(cands.begin(), cands.end(), [](const Cand& a, const Cand& b) {
        if (a.u != b.u) return a.u < b.u;
        if (a.v != b.v) return a.v < b.v;
        return a.w < b.w;
    });
    int n3 = count_n3(G);
    auto created_by = [&](int u, int v) {
        int created = 0;
        for (const auto& edge : G.succ[v]) {
            if (G.has_edge(edge.target, u)) ++created;
        }
        return created;
    };
    for (const auto& c : cands) {
        if (n3 >= target_n3) break;
        if (G.has_edge(c.u, c.v)) continue;
        int created = created_by(c.u, c.v);
        if (created <= 0) continue;
        G.add_edge(c.u, c.v, 1);
        n3 += created;
    }
    return n3;
}

DiGraph embed_scar(const DiGraph& scar, int host_n) {
    DiGraph host = generate_bethe_fragment(host_n);
    int core = scar.n;
    std::vector<std::pair<int, int>> drop;
    for (int u = 0; u < core; ++u) {
        for (const auto& e : host.succ[u]) {
            if (e.target < core) drop.push_back({u, e.target});
        }
    }
    for (auto [u, v] : drop) host.remove_edge(u, v);
    for (int u = 0; u < core; ++u) {
        for (const auto& e : scar.succ[u]) host.add_edge(u, e.target, e.H);
    }
    return host;
}

std::vector<int> shell_labels(const DiGraph& G, int core) {
    std::vector<std::vector<int>> und(G.n);
    for (int u = 0; u < G.n; ++u) {
        for (const auto& e : G.succ[u]) {
            und[u].push_back(e.target);
            und[e.target].push_back(u);
        }
    }
    std::vector<int> dist(G.n, -1);
    std::deque<int> q;
    for (int u = 0; u < core; ++u) {
        dist[u] = 0;
        q.push_back(u);
    }
    while (!q.empty()) {
        int u = q.front();
        q.pop_front();
        for (int v : und[u]) {
            if (dist[v] >= 0) continue;
            dist[v] = dist[u] + 1;
            q.push_back(v);
        }
    }
    return dist;
}

int event_bin(int du, int dv) {
    // 0 core, 1 boundary (crosses the core), 2 shell1, 3 shell2, 4 far
    if (du == 0 && dv == 0) return 0;
    if (du == 0 || dv == 0) return 1;
    int d = std::min(du, dv);
    if (d <= 1) return 2;
    if (d == 2) return 3;
    return 4;
}

struct Activity {
    int tick = 0;
    int n3 = 0;
    int bins[5] = {0, 0, 0, 0, 0};
    int scar_chords = 0;
    int scar_edges = 0;
    int core_n3 = 0;
};

std::set<std::pair<int, int>> pair_set(const DiGraph& G, int core_only) {
    std::set<std::pair<int, int>> s;
    for (int u = 0; u < G.n; ++u) {
        for (const auto& e : G.succ[u]) {
            if (core_only >= 0 && (u >= core_only || e.target >= core_only)) continue;
            s.insert({u, e.target});
        }
    }
    return s;
}

void diff_bins(const DiGraph& before, const DiGraph& after, const std::vector<int>& dist, int* bins) {
    auto mark = [&](int u, int v) {
        int du = u < static_cast<int>(dist.size()) ? dist[u] : 99;
        int dv = v < static_cast<int>(dist.size()) ? dist[v] : 99;
        if (du < 0) du = 99;
        if (dv < 0) dv = 99;
        bins[event_bin(du, dv)]++;
    };
    std::set<std::pair<int, int>> a, b;
    for (int u = 0; u < before.n; ++u)
        for (const auto& e : before.succ[u]) a.insert({u, e.target});
    for (int u = 0; u < after.n; ++u)
        for (const auto& e : after.succ[u]) b.insert({u, e.target});
    for (auto e : b) if (!a.count(e)) mark(e.first, e.second);
    for (auto e : a) if (!b.count(e)) mark(e.first, e.second);
}

int run_scar(double mu, double lam, uint64_t seed0, const std::string& outdir) {
    const int core_n = 160;
    const int host_n = 640;
    const int small_steps = 160;
    const int host_steps = 250;
    const double rho = 0.16;
    const uint64_t seeds[3] = {seed0 + 160000487ull, seed0 + 160000488ull, seed0 + 160000489ull};

    DiGraph clean = generate_bethe_fragment(core_n);
    DiGraph host_probe = generate_bethe_fragment(host_n);
    int missing = 0;
    for (int u = 0; u < core_n; ++u)
        for (const auto& e : clean.succ[u])
            if (!host_probe.has_edge(u, e.target)) ++missing;
    if (missing != 0) {
        std::cerr << "Bethe-160 is not a prefix of Bethe-640 (" << missing << " edges).\n";
        return 1;
    }
    std::filesystem::create_directories(outdir);
    write_graph(outdir + "/clean_bethe_N160.txt", clean, 0, 0);
    auto clean_pairs = pair_set(clean, -1);

    std::cout << "Scar geometry. Paper tick, unstopped. Seeds from the N=160 death traces.\n";
    std::cout << "mu=" << mu << "  lambda=" << lam << "\n" << std::flush;

    struct Frozen {
        DiGraph graph;
        uint64_t seed;
        int tick;
        int n3_peak;
    };
    std::vector<Frozen> frozen;
    std::ofstream manifest(outdir + "/manifest.csv");
    manifest << "role,seed,n,tick,n3,edges,path\n";
    manifest << "clean,0,160,0,0," << edge_recs(clean).size() << ",clean_bethe_N160.txt\n";

    const int phase1 = 3;
    const int phase2 = 6;
    const int total_jobs = phase1 + phase2;
    int jobs_done = 0;
    auto wall0 = std::chrono::steady_clock::now();
    auto last_draw = wall0;
    const bool tty = QBD_STDOUT_TTY();
    int last_len = 0;
    long long ticks = 0;
    long long prev_ticks = 0;
    auto report = [&](bool force) {
        auto now = std::chrono::steady_clock::now();
        double since = std::chrono::duration<double>(now - last_draw).count();
        if (!force && since < (tty ? 0.25 : 1.0)) return;
        double rate = since > 0.05 ? (ticks - prev_ticks) / since : 0.0;
        bool waiting = since > 0.05 && ticks == prev_ticks && jobs_done < total_jobs;
        prev_ticks = ticks;
        last_draw = now;
        double elapsed = std::chrono::duration<double>(now - wall0).count();
        double eta = jobs_done > 0 ? elapsed * (total_jobs - jobs_done) / jobs_done : -1.0;
        int pct = 100 * jobs_done / total_jobs;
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
            "scar %d/%d %s %3d%%  el %s  eta %s  %6.0f tick/s%s",
            jobs_done, total_jobs, bar.c_str(), pct, format_hms(elapsed).c_str(),
            format_hms(eta).c_str(), rate, waiting ? "  WAIT" : "");
        std::string text(line);
        if (static_cast<int>(text.size()) < last_len) text.append(last_len - text.size(), ' ');
        last_len = static_cast<int>(text.size());
        if (tty) std::cout << "\r" << text << std::flush;
        else std::cout << text << "\n" << std::flush;
    };

    for (uint64_t seed : seeds) {
        DiGraph G = generate_bethe_fragment(core_n);
        int target = std::max(1, static_cast<int>(std::ceil(rho * core_n)));
        place_cycles(G, target);
        TraversalScratchpad scratch;
        std::mt19937_64 rng(seed);
        std::uniform_real_distribution<double> dist(0.0, 1.0);
        int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(core_n))) + 3);
        DiGraph peak = G;
        int n3_peak = count_n3(G);
        int peak_tick = 0;
        int frozen_tick = -1;
        int n3 = n3_peak;
        for (int step = 0; step < small_steps; ++step) {
            execute_parallel_tick(G, mu, lam, L_cut, scratch, rng, dist);
            ++ticks;
            n3 = count_n3(G);
            if (n3 > n3_peak) {
                n3_peak = n3;
                peak = G;
                peak_tick = step + 1;
            }
            auto sites = find_legal_addition_sites(G, L_cut, scratch);
            if (n3 == 0 && sites.empty()) {
                frozen_tick = step + 1;
                break;
            }
            report(false);
        }
        if (frozen_tick < 0) frozen_tick = small_steps;
        std::ostringstream peak_name, fr_name;
        peak_name << "peak_N160_seed" << seed << ".txt";
        fr_name << "frozen_N160_seed" << seed << ".txt";
        write_graph(outdir + "/" + peak_name.str(), peak, peak_tick, n3_peak);
        write_graph(outdir + "/" + fr_name.str(), G, frozen_tick, n3);
        manifest << "peak," << seed << ",160," << peak_tick << "," << n3_peak << ","
                 << edge_recs(peak).size() << "," << peak_name.str() << "\n";
        manifest << "frozen," << seed << ",160," << frozen_tick << "," << n3 << ","
                 << edge_recs(G).size() << "," << fr_name.str() << "\n";
        frozen.push_back({G, seed, frozen_tick, n3_peak});
        ++jobs_done;
        report(true);
    }

    std::ofstream activity(outdir + "/boundary_activity.csv");
    activity << "arm,seed,tick,n3,core_events,boundary_events,shell1_events,shell2_events,far_events,"
                "scar_chords_left,scar_edges_left,core_n3\n";

    std::cout << (tty ? "\n" : "");
    std::cout << "Frozen cores captured. Embedding each in Bethe N=640 and igniting the adjacent shell.\n";

    struct Drag {
        uint64_t seed;
        int chords0;
        int chords_end;
        int edges0;
        int edges_end;
        int core_n3_max;
        int scar_ticks;
        int control_ticks;
        long long bins_scar[5];
        long long bins_control[5];
        int shell_nodes[5];
    };
    std::vector<Drag> drags;

    for (const auto& item : frozen) {
        auto scar_edges = pair_set(item.graph, -1);
        std::set<std::pair<int, int>> chords;
        for (auto e : scar_edges) if (!clean_pairs.count(e)) chords.insert(e);

        DiGraph scar_host = embed_scar(item.graph, host_n);
        DiGraph control = generate_bethe_fragment(host_n);
        auto dist_s = shell_labels(scar_host, core_n);
        auto dist_c = shell_labels(control, core_n);
        // The halo beyond the 160-node prefix is only two hops deep, so it
        // contains no directed 2-path of its own. Ignite on 2-paths that touch
        // shell 1 and close an edge with one foot outside the core.
        auto admit = [&](const std::vector<int>& dist) {
            return [&dist](int u, int v, int w) {
                if (u < 160 && v < 160) return false;
                return dist[u] == 1 || dist[v] == 1 || dist[w] == 1;
            };
        };
        int ignited_s = place_cycles_where(scar_host, 26, admit(dist_s));
        int ignited_c = place_cycles_where(control, 26, admit(dist_c));
        if (ignited_s < 10 || ignited_c < 10) {
            std::cerr << "Adjacent ignition failed: scar N3=" << ignited_s
                      << " control N3=" << ignited_c << "\n";
            return 1;
        }
        std::ostringstream s0, c0;
        s0 << "embed_t0_scar_seed" << item.seed << ".txt";
        c0 << "embed_t0_control_seed" << item.seed << ".txt";
        write_graph(outdir + "/" + s0.str(), scar_host, 0, ignited_s);
        write_graph(outdir + "/" + c0.str(), control, 0, ignited_c);
        manifest << "embed_t0_scar," << item.seed << ",640,0," << ignited_s << ","
                 << edge_recs(scar_host).size() << "," << s0.str() << "\n";
        manifest << "embed_t0_control," << item.seed << ",640,0," << ignited_c << ","
                 << edge_recs(control).size() << "," << c0.str() << "\n";

        Drag drag{};
        drag.seed = item.seed;
        drag.chords0 = static_cast<int>(chords.size());
        drag.edges0 = static_cast<int>(scar_edges.size());
        for (int d : dist_s) {
            if (d < 0) continue;
            int bin = d == 0 ? 0 : (d == 1 ? 2 : (d == 2 ? 3 : 4));
            drag.shell_nodes[bin]++;
        }

        auto evolve = [&](DiGraph& G, const std::vector<int>& dist, const char* arm, long long* bins_out, int& core_max) {
            TraversalScratchpad scratch;
            std::mt19937_64 rng(item.seed);
            std::uniform_real_distribution<double> draw(0.0, 1.0);
            int L_cut = std::max(1, static_cast<int>(std::floor(std::log2(host_n))) + 3);
            int end_tick = host_steps;
            for (int step = 0; step < host_steps; ++step) {
                DiGraph before = G;
                execute_parallel_tick(G, mu, lam, L_cut, scratch, rng, draw);
                ++ticks;
                int bins[5] = {0, 0, 0, 0, 0};
                diff_bins(before, G, dist, bins);
                int n3 = count_n3(G);
                int cn3 = count_core_n3(G, core_n);
                core_max = std::max(core_max, cn3);
                int chords_left = 0, edges_left = 0;
                for (int u = 0; u < core_n; ++u) {
                    for (const auto& e : G.succ[u]) {
                        if (e.target >= core_n) continue;
                        if (scar_edges.count({u, e.target})) ++edges_left;
                        if (chords.count({u, e.target})) ++chords_left;
                    }
                }
                activity << arm << "," << item.seed << "," << (step + 1) << "," << n3;
                for (int b = 0; b < 5; ++b) {
                    activity << "," << bins[b];
                    bins_out[b] += bins[b];
                }
                activity << "," << chords_left << "," << edges_left << "," << cn3 << "\n";
                auto sites = find_legal_addition_sites(G, L_cut, scratch);
                if (n3 == 0 && sites.empty()) {
                    end_tick = step + 1;
                    break;
                }
                report(false);
            }
            return end_tick;
        };

        drag.scar_ticks = evolve(scar_host, dist_s, "scar", drag.bins_scar, drag.core_n3_max);
        int dummy = 0;
        drag.control_ticks = evolve(control, dist_c, "control", drag.bins_control, dummy);
        int control_end = drag.control_ticks;
        (void)control_end;
        int chords_left = 0, edges_left = 0;
        for (int u = 0; u < core_n; ++u) {
            for (const auto& e : scar_host.succ[u]) {
                if (e.target >= core_n) continue;
                if (scar_edges.count({u, e.target})) ++edges_left;
                if (chords.count({u, e.target})) ++chords_left;
            }
        }
        drag.chords_end = chords_left;
        drag.edges_end = edges_left;
        std::ostringstream s1, c1;
        s1 << "embed_end_scar_seed" << item.seed << ".txt";
        c1 << "embed_end_control_seed" << item.seed << ".txt";
        write_graph(outdir + "/" + s1.str(), scar_host, drag.scar_ticks, count_n3(scar_host));
        write_graph(outdir + "/" + c1.str(), control, control_end, count_n3(control));
        manifest << "embed_end_scar," << item.seed << ",640," << drag.scar_ticks << "," << count_n3(scar_host)
                 << "," << edge_recs(scar_host).size() << "," << s1.str() << "\n";
        manifest << "embed_end_control," << item.seed << ",640," << control_end << ","
                 << count_n3(control) << "," << edge_recs(control).size() << "," << c1.str() << "\n";
        drags.push_back(drag);
        jobs_done += 2;
        report(true);
    }
    if (tty) std::cout << "\n";

    std::cout << "\nBoundary drag, same adjacent ignition, scar core vs clean Bethe core\n";
    for (const auto& d : drags) {
        std::cout << "  seed " << d.seed
                  << "  chords " << d.chords_end << "/" << d.chords0
                  << "  frozen-edges " << d.edges_end << "/" << d.edges0
                  << "  core N3 max " << d.core_n3_max << "\n";
        std::cout << "    ticks scar " << d.scar_ticks << "  control " << d.control_ticks
                  << "  events scar  core " << d.bins_scar[0]
                  << "  boundary " << d.bins_scar[1]
                  << "  shell1 " << d.bins_scar[2]
                  << "  shell2 " << d.bins_scar[3]
                  << "  far " << d.bins_scar[4] << "\n";
        std::cout << "    events control  core " << d.bins_control[0]
                  << "  boundary " << d.bins_control[1]
                  << "  shell1 " << d.bins_control[2]
                  << "  shell2 " << d.bins_control[3]
                  << "  far " << d.bins_control[4] << "\n";
        std::cout << "    shell nodes core " << d.shell_nodes[0]
                  << " shell1 " << d.shell_nodes[2]
                  << " shell2 " << d.shell_nodes[3]
                  << " far " << d.shell_nodes[4] << "\n";
    }
    std::cout << "graphs: " << outdir << "\n";
    return 0;
}

int main(int argc, char** argv) {
    double mu = DEFAULT_MU_0;
    double lam = DEFAULT_LAMBDA_0;
    uint64_t seed = 7;
    std::string outdir = "explore/outputs/scars";
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        auto need = [&]() { return argv[++i]; };
        if (arg == "--mu") mu = std::stod(need());
        else if (arg == "--lambda") lam = std::stod(need());
        else if (arg == "--seed") seed = std::stoull(need());
        else if (arg == "--outdir") outdir = need();
    }
    return run_scar(mu, lam, seed, outdir);
}
