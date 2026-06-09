// Cell distances for stone/cracks/biomes
f32 voronoi(f32 x, f32 y) {
    i32 cx = floor(x), cy = floor(y);
    f32 minD = 1e9;
    for (neighbors in 3x3 cells)
        minD = min(minD, distToFeaturePoint(cx, cy, x, y));  // <-- nearest cell
    return minD;
}
