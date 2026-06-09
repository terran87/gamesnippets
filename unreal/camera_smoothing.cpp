// Exponential smoothing toward target
vec3 smoothFollow(vec3 current, vec3 target, float smooth, float dt) {
    float t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
