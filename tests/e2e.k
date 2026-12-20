import std;
import graph_matching from "..";

fn main() {
    // L0->R0, L0->R1, L1->R0 => max matching = 2 (L0-R1, L1-R0)
    var adj: bool[16] = [false; 16];
    adj[0 * 4 + 0] = true; adj[0 * 4 + 1] = true; adj[1 * 4 + 0] = true;
    let r = graph_matching::match_pairs(adj[..], 2, 2);
    assert(r.ok && r.matched == 2);

    let bad = graph_matching::match_pairs(adj[..], 0, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_matching::matching_diagnostic(bad.rc) == "invalid bipartite set dimensions");
    // edge coverage
    var adj_un: bool[16] = [false; 16];
    adj_un[0 * 4 + 0] = true; adj_un[1 * 4 + 0] = true;
    let r_un = graph_matching::match_pairs(adj_un[..], 2, 2);
    assert(r_un.ok && r_un.matched == 1);
    print("E2E OK");
}
