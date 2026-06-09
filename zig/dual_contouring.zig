// Sharp features via dual grid / QEF minimization
fn dualContour(Cell& c) {
    Vec3 pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    Vec3 normal = averageGradient(c);
    emitVertex(pos, normal);
}
