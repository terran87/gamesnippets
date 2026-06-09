// Swept test prevents tunneling at high speed
Bool sweptAABB(AABB moving, vec3 vel, Float dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    return aabbOverlap(moving, expanded);  // <-- continuous broadphase
}
