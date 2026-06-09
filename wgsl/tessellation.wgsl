@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Hull shader subdivides patches on GPU
// Tess eval: interpolate control points by tessCoord
vec3<f32> pos = mix(mix(p0,p1,u), mix(p2,p3,u), v);  // <-- subdivided surface
