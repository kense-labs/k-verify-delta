import std;
import verify_delta from "..";

fn main() {
    // initial=0b1111 (15), required=0b0101 (5) => minimizes to 5, removing 2 steps
    let r = verify_delta::minimize_trace(15, 5, 4);
    assert(r.ok && r.minimal_mask == 5 && r.minimal_len == 2 && r.removed_steps == 2);

    let e = verify_delta::minimize_trace(3, 5, 4);
    assert(!e.ok && e.rc == 2);
    assert(verify_delta::delta_diagnostic(e.rc) == "initial_trace_does_not_reproduce_failure");
    assert(verify_delta::delta_diagnostic(99) == "unknown_error");
    let e1 = verify_delta::minimize_trace(15, 5, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
