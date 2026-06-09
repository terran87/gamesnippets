// Exponential smoothing toward target
Vector3 smoothFollow(Vector3 current, Vector3 target, float smooth, float dt) {
    float t = 1.0f - exp(-smooth * dt);
    return lerp(current, target, t);  // <-- damped chase
}
