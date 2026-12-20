import std;
import column_join from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in 0..4 {
        for l0 in 0..3 {
            for r0 in 0..3 {
                let lk: i64[2] = [l0, 1];
                let rk: i64[2] = [r0, 1];
                let exp = kind == 1 || kind == 2;
                var wo: i64 = 0;
                var wu: i64 = 0;
                if exp {
                    for i in 0..2 {
                        var h: i64 = 0;
                        for j in 0..2 {
                            if lk[i] > 0 && lk[i] == rk[j] { h += 1; }
                        }
                        if h > 0 { wo += h; } else if kind == 2 { wo += 1; wu += 1; }
                    }
                }
                let r = column_join::join_tables(lk[..], 2, rk[..], 2, kind);
                let post = if exp { r.rc == 0 && r.out_rows == wo && r.unmatched_left == wu } else { r.rc > 0 && r.out_rows == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
