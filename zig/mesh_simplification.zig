// Edge collapse reduces triangle count
fn simplify(Mesh& m, i32 targetTris) {
    while (m.triCount > targetTris) {
        Edge e = findMinimumCostEdge(m);  // <-- quadric error metric
        collapseEdge(m, e);
    }
}
