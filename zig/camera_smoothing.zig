// Exponential smoothing toward target
Vec3 smoothFollow(Vec3 current, Vec3 target, f32 smooth, f32 dt) {
    f32 t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
