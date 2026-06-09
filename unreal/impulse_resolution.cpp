// Apply collision impulse to velocities
void Uresolve::Run(Contact& c) {
    float j = -(1 + restitution) * dot(relVel, c.normal) / invMassSum;
    c.a.vel -= c.normal * (j * c.a.invMass);  // <-- impulse along normal
    c.b.vel += c.normal * (j * c.b.invMass);
}
