// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    Vector3 axes[15];
    gatherAxes(a, b, axes);
    foreach (var axis in axes) {
        if (!overlapOnAxis(a, b, axis)) return false;
}  // <-- SAT for OBB
    return true;
}
