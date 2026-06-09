cbuffer Constants : register(b0) { float4 params; };

// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    float3 axes[15];
    gatherAxes(a, b, axes);
    for (auto axis : axes)
        if (!overlapOnAxis(a, b, axis)) return float4(false, 1.0);  // <-- SAT for OBB
    return true;
}
