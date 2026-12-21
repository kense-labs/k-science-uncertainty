namespace science_uncertainty;

import std;
import math;
import .internal.science_uncertainty_core;

struct Uncertain {
    ok:    bool = false,
    rc:    i64  = 0,
    value: f64  = 0.0,
    sigma: f64  = 0.0,
}

inline fn uncertainty_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid operation code"; }
    if rc == 2 { return "invalid sigma or correlation"; }
    return "division by zero";
}

// op: 0=add, 1=sub, 2=mul, 3=div
inline fn propagate_error(op: i64, x: f64, sx: f64, y: f64, sy: f64, rho: f64) -> Uncertain {
    if op < 0 || op > 3 {
        return Uncertain { ok: false, rc: 1, .. };
    }
    if sx < 0.0 || sy < 0.0 || rho < -1.0 || rho > 1.0 {
        return Uncertain { ok: false, rc: 2, .. };
    }
    if op == 0 {
        return Uncertain { ok: true, rc: 0, value: x + y, sigma: science_uncertainty_core::quad_combine(sx, sy, rho) };
    }
    if op == 1 {
        return Uncertain { ok: true, rc: 0, value: x - y, sigma: science_uncertainty_core::quad_combine(sx, -sy, rho) };
    }
    if op == 2 {
        return Uncertain { ok: true, rc: 0, value: x * y, sigma: science_uncertainty_core::quad_combine(y * sx, x * sy, rho) };
    }
    if abs(y) < 1.0e-12 {
        return Uncertain { ok: false, rc: 3, .. };
    }
    let val = x / y;
    let sig = science_uncertainty_core::quad_combine(sx / y, -x * sy / (y * y), rho);
    return Uncertain { ok: true, rc: 0, value: val, sigma: sig };
}
