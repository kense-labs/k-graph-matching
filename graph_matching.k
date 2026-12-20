namespace graph_matching;

import std;
import .internal.graph_matching_core;

struct MatchResult {
    ok:      bool = false,
    rc:      i64  = 0,
    matched: i64  = 0,
}

fn matching_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid bipartite set dimensions";
}

fn match_pairs(adj: const bool[:], nl: i64, nr: i64) -> MatchResult {
    if nl <= 0 || nr <= 0 || nl > 4 || nr > 4 || adj.len < 16 {
        return MatchResult { ok: false, rc: 1, matched: 0 };
    }
    var match_r: i64[4] = [-1; 4];
    var matched: i64    = 0;
    for u in 0..nl {
        var seen: bool[4] = [false; 4];
        if graph_matching_core::try_kuhn(adj, nl, nr, u, seen[..], match_r[..]) { matched += 1; }
    }
    return MatchResult { ok: true, rc: 0, matched: matched };
}
