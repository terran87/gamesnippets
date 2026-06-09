// Evenly spaced random points
[dynamic]vec2 poissonDisk(f32 r, Rect bounds) {
    Grid backgroundCell(r / sqrt(2));
    [dynamic]vec2 points;
    spawnInitial(points, backgroundCell);
    while (!active.empty()) {
        vec2 p = randomAround(active.back(), r);
        if (valid(p, points, backgroundCell)) { points.push_back(p); active.push_back(p); }  // <-- Bridson
    }
    return points;
}
