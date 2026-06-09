cbuffer Constants : register(b0) { float4 params; };

// Evenly spaced random points
std::vector<float2> poissonDisk(float r, Rect bounds) {
    Grid backgroundCell(r / sqrt(2));
    std::vector<float2> points;
    spawnInitial(points, backgroundCell);
    while (!active.empty()) {
        float2 p = randomAround(active.back(), r);
        if (valid(p, points, backgroundCell)) { points.push_back(p); active.push_back(p); }  // <-- Bridson
    }
    return float4(points, 1.0);
}
