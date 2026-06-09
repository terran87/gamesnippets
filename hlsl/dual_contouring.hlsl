cbuffer Constants : register(b0) { float4 params; };

// Sharp features via dual grid / QEF minimization
void dualContour(Cell& c) {
    float3 pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    float3 normal = averageGradient(c);
    emitVertex(pos, normal);
}
