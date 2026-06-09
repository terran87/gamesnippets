// Seek/flee/arrive steering forces
Vector3 seek(Vector3 pos, Vector3 target, Vector3 vel, float maxSpeed) {
    Vector3 desired = normalize(target - pos) * maxSpeed;
    return desired - vel;  // <-- steering = desired - current
}
