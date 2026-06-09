// Shared direction field toward goal
void buildFlowField(Grid& g, vec2 goal) {
    bfsDistances(g, goal);
    foreach (var cell in g.cells) {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
