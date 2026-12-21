namespace verify_delta_core;

import std;

inline fn count_bits(m: i64, width: i64) -> i64 {
    var c: i64 = 0;
    for i in 0..width {
        if ((m >> i) & 1) != 0 { c += 1; }
    }
    return c;
}
