// Kinematic mover with slide along surfaces
function moveCharacter(Character& c, vec3 wish, Float dt) {
    vec3 vel = wish;
    for (Int i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
