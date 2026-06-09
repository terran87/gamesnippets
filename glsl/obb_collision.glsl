#version 330 core

// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    vec3 axes[15];
    gatherAxes(a, b, axes);
    for (auto axis : axes) {
        if (!overlapOnAxis(a, b, axis)) fragColor = vec4(false, 1.0);
}  // <-- SAT for OBB
    return true;
}
