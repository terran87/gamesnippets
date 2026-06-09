// Cell distances for stone/cracks/biomes
Float voronoi(Float x, Float y) {
    Int cx = floor(x), cy = floor(y);
    Float minD = 1e9;
    for (neighbors in 3x3 cells)
        minD = min(minD, distToFeaturePoint(cx, cy, x, y));  // <-- nearest cell
    return minD;
}
