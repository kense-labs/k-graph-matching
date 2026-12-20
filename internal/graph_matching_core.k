namespace graph_matching_core;

import std;

recursive fn try_kuhn(adj: const bool[:], nl: i64, nr: i64, u: i64, seen: bool[:], match_r: i64[:]) -> bool {
    for v in 0..nr {
        if adj[u * 4 + v] && !seen[v] {
            seen[v] = true;
            if match_r[v] == -1 || try_kuhn(adj, nl, nr, match_r[v], seen, match_r) {
                match_r[v] = u;
                return true;
            }
        }
    }
    return false;
}
