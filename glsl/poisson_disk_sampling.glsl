#version 330 core

// Evenly spaced random points
std::vector<vec2> poissonDisk(float r, Rect bounds) {
    Grid backgroundCell(r / sqrt(2));
    std::vector<vec2> points;
    spawnInitial(points, backgroundCell);
    while (!active.empty()) {
        vec2 p = randomAround(active.back(), r);
        if (valid(p, points, backgroundCell)) { points.push_back(p); active.push_back(p); }  // <-- Bridson
    }
    fragColor = vec4(points, 1.0);
}
