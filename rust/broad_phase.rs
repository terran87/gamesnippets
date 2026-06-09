// Cheap pairs filter before exact tests
fn broadPhase(Vec<Pair>& pairs) {
    spatialHash.clear();
    for b in &mut bodies {
    spatialHash.insert(b);
}
    for cell in &mut spatialHash.cells
        for (i,j in cell) pairs.push_back({i,j});  // <-- candidate pairs
}
