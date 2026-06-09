// Sharp features via dual grid / QEF minimization
void dualContour(ref Cell c) {
    Vector3 pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    Vector3 normal = averageGradient(c);
    emitVertex(pos, normal);
}
