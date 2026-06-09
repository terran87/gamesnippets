cbuffer Constants : register(b0) { float4 params; };

// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, float3 vel, float dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return float4(aabbOverlap(moving, expanded), 1.0);  // <-- continuous broadphase
}
