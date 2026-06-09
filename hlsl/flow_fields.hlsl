cbuffer Constants : register(b0) { float4 params; };

// Shared direction field toward goal
void buildFlowField(Grid& g, float2 goal) {
    bfsDistances(g, goal);
    for (auto& cell : g.cells)
        cell.dir = towardLowestNeighbor(cell);  // <-- many units, one field
}
