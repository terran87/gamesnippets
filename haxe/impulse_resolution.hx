// Apply collision impulse to velocities
function resolve(Contact& c) {
    Float j = -(1 + restitution) * dot(relVel, c.normal) / invMassSum;
    c.a.vel -= c.normal * (j * c.a.invMass);  // <-- impulse along normal
    c.b.vel += c.normal * (j * c.b.invMass);
}
