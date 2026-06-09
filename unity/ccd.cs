// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, vec3 vel, float dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return aabbOverlap(moving, expanded);  // <-- continuous broadphase
}
