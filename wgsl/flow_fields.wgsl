@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Shared direction field toward goal
void buildFlowField(Grid& g, vec2<f32> goal) {
    bfsDistances(g, goal);
    for (auto& cell : g.cells)
        cell.dir = towardLowestNeighbor(cell);  // <-- many units, one field
}
