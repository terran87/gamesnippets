// Cheap pairs filter before exact tests
broadPhase :: proc([dynamic]Pair& pairs) {
    spatialHash.clear();
    for &b in bodies {
    spatialHash.insert(b);
}
    for &cell in spatialHash.cells
        for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
}
