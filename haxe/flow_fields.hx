// Shared direction field toward goal
function buildFlowField(Grid& g, vec2 goal) {
    bfsDistances(g, goal);
    for (cell in g.cells) {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
