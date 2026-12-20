import std;
import math;
import science_uncertainty from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rhos = [-1.5, -1.0, 0.0, 1.0, 1.5];
    for op in 0..4 {
        for ri in 0..5 {
            let rho = rhos[ri];
            let res = science_uncertainty::propagate_error(op, 4.0, 0.3, 2.0, 0.4, rho);
            let exp = rho >= -1.0 && rho <= 1.0;
            let post = if exp {
                res.rc == 0 && res.sigma >= 0.0 && (op != 0 || rho != 0.0 || abs(res.sigma - 0.5) < 1.0e-12)
            } else {
                res.rc == 2
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
