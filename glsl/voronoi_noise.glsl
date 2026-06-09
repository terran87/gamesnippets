// Cell distances for stone/cracks/biomes
// CPU-side technique — pseudo-code in shader comment form
// float voronoi(float x, float y) {
//     int cx = floor(x), cy = floor(y);
//     float minD = 1e9;
//     for (neighbors in 3x3 cells)
//         minD = min(minD, distToFeaturePoint(cx, cy, x, y));  // <-- nearest cell
//     return minD;
// }