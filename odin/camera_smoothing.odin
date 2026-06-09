// Exponential smoothing toward target
vec3 smoothFollow(vec3 current, vec3 target, f32 smooth, f32 dt) {
    f32 t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
