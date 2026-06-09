// Cheap pairs filter before exact tests
fn broadPhase(ArrayList(Pair)& pairs) {
    spatialHash.clear();
    for (bodies) |*const| b {
    spatialHash.insert(b);
}
    for (spatialHash.cells) |*const| cell
        for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
}
