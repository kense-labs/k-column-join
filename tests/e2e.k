import std;
import column_join from "..";

fn main() {
    let lk: i64[3] = [1, 0, 2];
    let rk: i64[3] = [1, 1, 0];
    let ri = column_join::join_tables(lk[..], 3, rk[..], 3, 1);
    assert(ri.ok && ri.out_rows == 2 && ri.unmatched_left == 0);
    let rl = column_join::join_tables(lk[..], 3, rk[..], 3, 2);
    assert(rl.ok && rl.out_rows == 4 && rl.unmatched_left == 2);

    let bad = column_join::join_tables(lk[..], 3, rk[..], 3, 9);
    assert(!bad.ok && bad.rc == 1);
    assert(column_join::join_diagnostic(bad.rc) == "unsupported join type (use 1=INNER, 2=LEFT)");
    print("E2E OK");
}
