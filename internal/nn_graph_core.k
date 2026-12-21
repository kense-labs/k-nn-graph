namespace nn_graph_core;

import std;

inline fn eval_op(op: i64, a: f64, b: f64, cval: f64) -> f64 {
    if op == 0 { return cval; }
    if op == 1 { return a + b; }
    if op == 2 { return a * b; }
    return if a > 0.0 { a } else { 0.0 };
}
