namespace column_join;

import std;
import .internal.column_join_core;

struct JoinStats {
    ok:             bool = false,
    rc:             i64  = 0,
    out_rows:       i64  = 0,
    unmatched_left: i64  = 0,
}

inline fn join_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "unsupported join type (use 1=INNER, 2=LEFT)";
}

// Keys <= 0 represent SQL NULL (NULL never equals NULL)
inline fn join_tables(lkeys: const i64[:], ln: i64, rkeys: const i64[:], rn: i64, kind: i64) -> JoinStats {
    if !column_join_core::valid_join_kind(kind) || ln < 0 || rn < 0 || ln > lkeys.len || rn > rkeys.len {
        return JoinStats { ok: false, rc: 1, out_rows: 0, unmatched_left: 0 };
    }
    var out_r: i64 = 0;
    var unm:   i64 = 0;
    for i in 0..ln {
        var hits: i64 = 0;
        for j in 0..rn {
            if lkeys[i] > 0 && lkeys[i] == rkeys[j] {
                hits += 1;
            }
        }
        if hits > 0 {
            out_r += hits;
        } else if kind == 2 {
            out_r += 1;
            unm += 1;
        }
    }
    return JoinStats { ok: true, rc: 0, out_rows: out_r, unmatched_left: unm };
}
