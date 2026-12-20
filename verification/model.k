import std;
import math;
import nn_graph from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..5 {
        for lhs_ok in 0..2 {
            var g = nn_graph::ComputeGraph { .. };
            nn_graph::add_node(g, 0, -1, -1, -2.0);
            nn_graph::add_node(g, 0, -1, -1, 3.0);
            let lhs: i64 = if lhs_ok == 1 { 0 } else { 5 };
            let res = nn_graph::add_node(g, op, lhs, 1, 4.0);
            let expected = op >= 0 && op <= 3 && (op == 0 || lhs_ok == 1);
            let post = if expected {
                res.rc == 0 && res.node_id == 2 && (op != 3 || abs(res.value) < 1.0e-12)
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
