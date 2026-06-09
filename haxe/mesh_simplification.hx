// Edge collapse reduces triangle count
function simplify(Mesh& m, Int targetTris) {
    while (m.triCount > targetTris) {
        Edge e = findMinimumCostEdge(m);  // <-- quadric error metric
        collapseEdge(m, e);
    }
}
