#include <metal_stdlib>
using namespace metal;

// Pull camera in when geometry blocks view
float3 resolveCameraCollision(float3 from, float3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return h.pos + h.normal * skinWidth;  // <-- shorten ray
    return to;
}
