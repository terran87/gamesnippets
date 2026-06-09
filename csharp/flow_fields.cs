// Shared direction field toward goal
void buildFlowField(ref Grid g, Vector2 goal) {
    bfsDistances(g, goal);
    foreach (var cell in g.cells) {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
