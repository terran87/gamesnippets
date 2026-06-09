#version 330 core

// Seek/flee/arrive steering forces
vec3 seek(vec3 pos, vec3 target, vec3 vel, float maxSpeed) {
    vec3 desired = normalize(target - pos) * maxSpeed;
    fragColor = vec4(desired - vel, 1.0);  // <-- steering = desired - current
}
