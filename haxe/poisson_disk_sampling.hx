// Evenly spaced random points
Array<vec2> poissonDisk(Float r, Rect bounds) {
    Grid backgroundCell(r / sqrt(2));
    Array<vec2> points;
    spawnInitial(points, backgroundCell);
    while (!active.empty()) {
        vec2 p = randomAround(active.back(), r);
        if (valid(p, points, backgroundCell)) { points.push_back(p); active.push_back(p); }  // <-- Bridson
    }
    return points;
}
