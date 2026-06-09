// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    Vec3 axes[15];
    gatherAxes(a, b, axes);
    for (axes) |item| axis {
        if (!overlapOnAxis(a, b, axis)) return false;
}  // <-- SAT for OBB
    return true;
}
