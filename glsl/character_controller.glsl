#version 330 core

// Kinematic mover with slide along surfaces
void moveCharacter(Character& c, vec3 wish, float dt) {
    vec3 vel = wish;
    for (int i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
