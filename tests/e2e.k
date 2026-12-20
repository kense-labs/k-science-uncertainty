import std;
import math;
import science_uncertainty from "..";

fn main() {
    let r = science_uncertainty::propagate_error(0, 10.0, 3.0, 20.0, 4.0, 0.0);
    assert(r.ok && abs(r.value - 30.0) < 1.0e-12 && abs(r.sigma - 5.0) < 1.0e-12);
    let corr = science_uncertainty::propagate_error(0, 10.0, 3.0, 20.0, 4.0, 1.0);
    assert(corr.ok && abs(corr.sigma - 7.0) < 1.0e-12);

    let bad = science_uncertainty::propagate_error(0, 1.0, -0.1, 2.0, 0.2, 0.0);
    assert(!bad.ok && bad.rc == 2);
    assert(science_uncertainty::uncertainty_diagnostic(bad.rc) == "invalid sigma or correlation");

    let bad_op = science_uncertainty::propagate_error(9, 1.0, 0.1, 2.0, 0.2, 0.0);
    assert(!bad_op.ok && bad_op.rc == 1);
    assert(science_uncertainty::uncertainty_diagnostic(0) == "ok");
    assert(science_uncertainty::uncertainty_diagnostic(1) == "invalid operation code");
    let sub = science_uncertainty::propagate_error(1, 10.0, 3.0, 4.0, 4.0, 0.0);
    assert(sub.ok && abs(sub.value - 6.0) < 1.0e-12 && abs(sub.sigma - 5.0) < 1.0e-12);
    let mul = science_uncertainty::propagate_error(2, 2.0, 0.1, 3.0, 0.2, 0.0);
    assert(mul.ok && abs(mul.value - 6.0) < 1.0e-12 && mul.sigma > 0.0);
    let dz = science_uncertainty::propagate_error(3, 10.0, 1.0, 0.0, 0.1, 0.0);
    assert(!dz.ok && dz.rc == 3);
    assert(science_uncertainty::uncertainty_diagnostic(3) == "division by zero");
    let dv = science_uncertainty::propagate_error(3, 10.0, 1.0, 2.0, 0.2, 0.0);
    assert(dv.ok && abs(dv.value - 5.0) < 1.0e-12 && dv.sigma > 0.0);
    print("E2E OK");
}
