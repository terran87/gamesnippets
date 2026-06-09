// Shared direction field toward goal
fn buildFlowField(Grid& g, vec2 goal) {
    bfsDistances(g, goal);
    for cell in &mut g.cells {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
