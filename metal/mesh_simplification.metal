// Edge collapse reduces triangle count
// CPU-side — pseudo Metal comment form
// void simplify(Mesh& m, int targetTris) {
// while (m.triCount > targetTris) {
// Edge e = findMinimumCostEdge(m);  // <-- quadric error metric
// collapseEdge(m, e);
// }
// }
