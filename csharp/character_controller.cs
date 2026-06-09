// Kinematic mover with slide along surfaces
void moveCharacter(ref Character c, Vector3 wish, float dt) {
    Vector3 vel = wish;
    for (int i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
