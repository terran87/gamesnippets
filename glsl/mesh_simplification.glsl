// Edge collapse reduces triangle count
// CPU-side technique — pseudo-code in shader comment form
// void simplify(Mesh& m, int targetTris) {
//     while (m.triCount > targetTris) {
//         Edge e = findMinimumCostEdge(m);  // <-- quadric error metric
//         collapseEdge(m, e);
//     }
// }