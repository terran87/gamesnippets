// Seek/flee/arrive steering forces
Vec3 seek(Vec3 pos, Vec3 target, Vec3 vel, f32 maxSpeed) {
    Vec3 desired = normalize(target - pos) * maxSpeed;
    return desired - vel;  // <-- steering = desired - current
}
