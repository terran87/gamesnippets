#include <metal_stdlib>
using namespace metal;

// Oriented boxes via separating axes
bool obbOverlap(OBB a, OBB b) {
    float3 axes[15];
    gatherAxes(a, b, axes);
    for (auto axis : axes)
        if (!overlapOnAxis(a, b, axis)) return false;  // <-- SAT for OBB
    return true;
}
