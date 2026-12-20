import std;
import graph_matching from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mask in 0..16 {
        var adj: bool[16] = [false; 16];
        let e00 = (mask & 1) != 0;
        let e01 = (mask & 2) != 0;
        let e10 = (mask & 4) != 0;
        let e11 = (mask & 8) != 0;
        adj[0] = e00; adj[1] = e01; adj[4] = e10; adj[5] = e11;
        let wm = if (e00 && e11) || (e01 && e10) { 2 } else if mask > 0 { 1 } else { 0 };
        let r = graph_matching::match_pairs(adj[..], 2, 2);
        law(idx, true, r.ok, r.rc == 0 && r.matched == wm);
        idx += 1;
    }
    // 4 invalid dimension cases
    var empty: bool[16] = [false; 16];
    for b in 0..4 {
        let nl = if b < 2 { 0 } else { 5 };
        let r = graph_matching::match_pairs(empty[..], nl, 2);
        law(idx, false, r.ok, r.rc > 0 && r.matched == 0);
        idx += 1;
    }
}
