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
    print("E2E OK");
}
