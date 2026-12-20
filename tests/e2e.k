import std;
import math;
import nn_graph from "..";

fn main() {
    var g = nn_graph::ComputeGraph { .. };
    let n0 = nn_graph::add_node(g, 0, -1, -1, -3.0);
    let n1 = nn_graph::add_node(g, 0, -1, -1, 5.0);
    let n2 = nn_graph::add_node(g, 1, n0.node_id, n1.node_id, 0.0);
    let n3 = nn_graph::add_node(g, 3, n2.node_id, -1, 0.0);
    assert(n3.ok && n3.node_id == 3 && abs(n3.value - 2.0) < 1.0e-12);

    let bad = nn_graph::add_node(g, 1, 0, 99, 0.0);
    assert(!bad.ok && bad.rc == 2);
    assert(nn_graph::graph_diagnostic(bad.rc) == "invalid predecessor index (DAG violation)");

    let b1 = nn_graph::add_node(g, 9, -1, -1, 0.0);
    assert(!b1.ok && b1.rc == 1);
    assert(nn_graph::graph_diagnostic(0) == "ok");
    assert(nn_graph::graph_diagnostic(1) == "invalid op code or graph capacity exceeded");
    print("E2E OK");
}
