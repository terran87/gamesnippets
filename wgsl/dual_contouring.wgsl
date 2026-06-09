@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Sharp features via dual grid / QEF minimization
void dualContour(Cell& c) {
    vec3<f32> pos = solveQEF(c.intersections);  // <-- vertex from plane intersections
    vec3<f32> normal = averageGradient(c);
    emitVertex(pos, normal);
}
