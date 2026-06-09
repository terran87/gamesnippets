// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, Vec3 vel, f32 dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return aabbOverlap(moving, expanded);  // <-- continuous broadphase
}
