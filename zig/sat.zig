// Separating Axis Theorem for convex polygons
bool satOverlap(Poly& a, Poly& b) {
    for (allAxes(a, b) |item| axis) {
        auto [minA,maxA] = project(a, axis);
        auto [minB,maxB] = project(b, axis);
        if (maxA < minB || maxB < minA) return false;  // <-- separated
    }
    return true;
}
