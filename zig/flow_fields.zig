// Shared direction field toward goal
fn buildFlowField(Grid& g, Vec2 goal) {
    bfsDistances(g, goal);
    for (g.cells) |*const| cell {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
