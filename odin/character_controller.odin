// Kinematic mover with slide along surfaces
moveCharacter :: proc(Character& c, vec3 wish, f32 dt) {
    vec3 vel = wish;
    for (int i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
