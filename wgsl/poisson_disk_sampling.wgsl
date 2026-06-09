@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Evenly spaced random points
std::vector<vec2<f32>> poissonDisk(f32 r, Rect bounds) {
    Grid backgroundCell(r / sqrt(2));
    std::vector<vec2<f32>> points;
    spawnInitial(points, backgroundCell);
    while (!active.empty()) {
        vec2<f32> p = randomAround(active.back(), r);
        if (valid(p, points, backgroundCell)) { points.push_back(p); active.push_back(p); }  // <-- Bridson
    }
    return points;
}
