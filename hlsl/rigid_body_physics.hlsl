// Integrate forces for rigid bodies
// CPU-side — pseudo HLSL comment form
// void step(RigidBody& b, float dt) {
//     b.vel += (b.force * b.invMass + gravity) * dt;
//     b.pos += b.vel * dt;
//     b.angVel += b.torque * b.invInertia * dt;  // <-- Newton-Euler
//     b.rot = integrateRotation(b.rot, b.angVel, dt);
// }
