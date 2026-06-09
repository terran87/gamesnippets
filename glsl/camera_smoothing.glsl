#version 330 core

// Exponential smoothing toward target
vec3 smoothFollow(vec3 current, vec3 target, float smooth, float dt) {
    float t = 1.0f - exp(-smooth * dt);
    fragColor = vec4(lerp(current, target, t), 1.0);  // <-- damped chase
}
