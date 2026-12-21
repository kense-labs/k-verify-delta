namespace verify_delta;

import std;
import .internal.verify_delta_core;

struct DeltaResult {
    ok:            bool = false,
    rc:            i64  = 0,
    minimal_mask:  i64  = 0,
    minimal_len:   i64  = 0,
    removed_steps: i64  = 0,
}

inline fn delta_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_trace_masks"; }
    if rc == 2 { return "initial_trace_does_not_reproduce_failure"; }
    return "unknown_error";
}

inline fn minimize_trace(initial_mask: i64, required_mask: i64, width: i64) -> DeltaResult {
    if width <= 0 || width > 16 || initial_mask < 0 || required_mask <= 0 || initial_mask >= (1 << width) || required_mask >= (1 << width) {
        return DeltaResult { ok: false, rc: 1, .. };
    }
    if (initial_mask & required_mask) != required_mask {
        return DeltaResult { ok: false, rc: 2, .. };
    }
    var cur = initial_mask;
    var removed: i64 = 0;
    for i in 0..width {
        let bit = 1 << i;
        if (cur & bit) != 0 {
            let trial = cur & (~bit);
            if (trial & required_mask) == required_mask {
                cur = trial;
                removed += 1;
            }
        }
    }
    return DeltaResult {
        ok:            true,
        rc:            0,
        minimal_mask:  cur,
        minimal_len:   verify_delta_core::count_bits(cur, width),
        removed_steps: removed,
    };
}
