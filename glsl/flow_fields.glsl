#version 330 core

// Shared direction field toward goal
void buildFlowField(Grid& g, vec2 goal) {
    bfsDistances(g, goal);
    for (auto& cell : g.cells) {
        cell.dir = towardLowestNeighbor(cell);
}  // <-- many units, one field
}
