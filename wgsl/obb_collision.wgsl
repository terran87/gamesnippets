@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    vec3<f32> axes[15];
    gatherAxes(a, b, axes);
    for (auto axis : axes)
        if (!overlapOnAxis(a, b, axis)) return false;  // <-- SAT for OBB
    return true;
}
