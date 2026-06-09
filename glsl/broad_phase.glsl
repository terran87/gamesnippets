// Cheap pairs filter before exact tests
// CPU-side technique — pseudo-code in shader comment form
// void broadPhase(std::vector<Pair>& pairs) {
//     spatialHash.clear();
//     for (auto& b : bodies) {
//     spatialHash.insert(b);
// }
//     for (auto& cell : spatialHash.cells)
//         for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
// }