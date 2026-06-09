@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Kinematic mover with slide along surfaces
void moveCharacter(Character& c, vec3<f32> wish, f32 dt) {
    vec3<f32> vel = wish;
    for (int i = 0; i < 4; ++i) {
        if (Hit h = sweepCapsule(c.pos, vel * dt))
            vel = slide(vel, h.normal);  // <-- non-physical walk
        else { c.pos += vel * dt; break; }
    }
}
