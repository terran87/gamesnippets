// Separating Axis Theorem for convex polygons
// CPU-side — pseudo HLSL comment form
// bool satOverlap(Poly& a, Poly& b) {
//     for (auto axis : allAxes(a, b)) {
//         auto [minA,maxA] = project(a, axis);
//         auto [minB,maxB] = project(b, axis);
//         if (maxA < minB || maxB < minA) return false;  // <-- separated
//     }
//     return true;
// }
