#include <metal_stdlib>
using namespace metal;

// Sharp features via dual grid / QEF minimization
void dualContour(Cell& c) {
    float3 pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    float3 normal = averageGradient(c);
    emitVertex(pos, normal);
}
