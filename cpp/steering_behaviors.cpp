// Seek/flee/arrive steering forces
vec3 seek(vec3 pos, vec3 target, vec3 vel, float maxSpeed) {
    vec3 desired = normalize(target - pos) * maxSpeed;
    return desired - vel;  // <-- steering = desired - current
}
