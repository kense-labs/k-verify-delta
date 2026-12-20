import std;
import verify_delta from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let reqs: i64[2] = [3, 5]; // 0b0011, 0b0101 (2 bits each)
    for ri in 0..2 {
        for init in 0..16 {
            let req = reqs[ri];
            let exp = (init & req) == req;
            var init_bits: i64 = 0;
            for b in 0..4 { if ((init >> b) & 1) != 0 { init_bits += 1; } }
            let r = verify_delta::minimize_trace(init, req, 4);
            let post = if exp {
                r.rc == 0 && r.minimal_mask == req && r.minimal_len == 2 && r.removed_steps == init_bits - 2
            } else {
                r.rc == 2
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
