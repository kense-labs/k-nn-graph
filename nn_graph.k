namespace nn_graph;

import std;
import .internal.nn_graph_core;

struct ComputeGraph {
    count: i64     = 0,
    ops:   i64[16] = [0; 16],
    lhs:   i64[16] = [-1; 16],
    rhs:   i64[16] = [-1; 16],
    vals:  f64[16] = [0.0; 16],
}

struct NodeResult {
    ok:      bool = false,
    rc:      i64  = 0,
    node_id: i64  = -1,
    value:   f64  = 0.0,
}

inline fn graph_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid op code or graph capacity exceeded"; }
    return "invalid predecessor index (DAG violation)";
}

// op: 0=CONST(cval), 1=ADD(lhs,rhs), 2=MUL(lhs,rhs), 3=RELU(lhs)
inline fn add_node(g: ComputeGraph&, op: i64, lhs: i64, rhs: i64, cval: f64) -> NodeResult {
    if op < 0 || op > 3 || g.count >= 16 {
        return NodeResult { ok: false, rc: 1, .. };
    }
    let n = g.count;
    if op == 1 || op == 2 {
        if lhs < 0 || lhs >= n || rhs < 0 || rhs >= n {
            return NodeResult { ok: false, rc: 2, .. };
        }
    } else if op == 3 {
        if lhs < 0 || lhs >= n {
            return NodeResult { ok: false, rc: 2, .. };
        }
    }
    let va = if op >= 1 { g.vals[lhs & 15] } else { 0.0 };
    let vb = if op == 1 || op == 2 { g.vals[rhs & 15] } else { 0.0 };
    let v = nn_graph_core::eval_op(op, va, vb, cval);
    let ni = n & 15;
    g.ops[ni] = op;
    g.lhs[ni] = lhs;
    g.rhs[ni] = rhs;
    g.vals[ni] = v;
    g.count = n + 1;
    return NodeResult { ok: true, rc: 0, node_id: n, value: v };
}
