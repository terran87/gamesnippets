// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    Vec3 axes[15];
    gatherAxes(a, b, axes);
    for axis in axes {
        if (!overlapOnAxis(a, b, axis)) return false;
}  // <-- SAT for OBB
    return true;
}
