// Sharp features via dual grid / QEF minimization
void UdualContour::Run(Cell& c) {
    vec3 pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    vec3 normal = averageGradient(c);
    emitVertex(pos, normal);
}
