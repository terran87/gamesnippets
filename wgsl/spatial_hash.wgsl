@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Hash world position to grid cell
int cellKey(vec2<f32> p, f32 cellSize) {
    int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    return cx * 73856093 ^ cy * 19349663;  // <-- fast spatial lookup
}
