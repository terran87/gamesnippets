// Velocity then position (common in games)
// CPU-side technique — pseudo-code in shader comment form
// void semiImplicitEuler(Body& b, float dt) {
//     b.vel += b.accel * dt;
//     b.pos += b.vel * dt;  // <-- symplectic Euler
// }