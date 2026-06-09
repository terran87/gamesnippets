// Cheap pairs filter before exact tests
function broadPhase(Array<Pair>& pairs) {
    spatialHash.clear();
    for (b in bodies) {
    spatialHash.insert(b);
}
    for (cell in spatialHash.cells)
        for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
}
