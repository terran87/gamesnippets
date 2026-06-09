// Kinematic mover with slide along surfaces
fn moveCharacter(&mut Character c, Vec3 wish, f32 dt) {
    Vec3 vel = wish;
    for (i32 i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
