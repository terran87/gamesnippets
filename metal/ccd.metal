#include <metal_stdlib>
using namespace metal;

// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, float3 vel, float dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return aabbOverlap(moving, expanded);  // <-- continuous broadphase
}
