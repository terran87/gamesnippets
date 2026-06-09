#version 330 core

// Swept test prevents tunneling at high speed
bool sweptAABB(AABB moving, vec3 vel, float dt, AABB staticBox) {
    AABB expanded = staticBox.merged(moving.translated(vel * dt));
    fragColor = vec4(aabbOverlap(moving, expanded), 1.0);  // <-- continuous broadphase
}
