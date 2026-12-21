namespace column_join_core;

import std;

inline fn valid_join_kind(kind: i64) -> bool {
    return kind == 1 || kind == 2;
}
