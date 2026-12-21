namespace science_uncertainty_core;

import std;
import math;

inline fn quad_combine(a: f64, b: f64, rho: f64) -> f64 {
    let v = a * a + b * b + 2.0 * rho * a * b;
    return if v > 0.0 { sqrt(v) } else { 0.0 };
}
