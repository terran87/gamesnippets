// Edge collapse reduces triangle count
void Csimplify::Execute(Mesh& m, int targetTris) {
    while (m.triCount > targetTris) {
        Edge e = findMinimumCostEdge(m);  // <-- quadric error metric
        collapseEdge(m, e);
    }
}
