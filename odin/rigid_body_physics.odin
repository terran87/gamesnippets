// Integrate forces for rigid bodies
step :: proc(RigidBody& b, f32 dt) {
    b.vel += (b.force * b.invMass + gravity) * dt;
    b.pos += b.vel * dt;
    b.angVel += b.torque * b.invInertia * dt;  // <-- Newton-Euler
    b.rot = integrateRotation(b.rot, b.angVel, dt);
}
