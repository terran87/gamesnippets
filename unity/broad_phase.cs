// Cheap pairs filter before exact tests
void broadPhase(List<Pair>& pairs) {
    spatialHash.clear();
    foreach (var b in bodies) {
    spatialHash.insert(b);
}
    foreach (var cell in spatialHash.cells)
        for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
}
