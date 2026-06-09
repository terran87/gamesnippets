// Oriented boxes via separating axes
Bool obbOverlap(OBB a, OBB b) {
    vec3 axes[15];
    gatherAxes(a, b, axes);
    for (auto axis : axes) {
        if (!overlapOnAxis(a, b, axis)) return false;
}  // <-- SAT for OBB
    return true;
}
