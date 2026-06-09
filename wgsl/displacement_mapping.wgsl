@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Tessellation displaces actual vertices
// Tess control/eval shader:
f32 disp = texture(heightMap, tessCoord).r;
pos += normal * disp * scale;  // <-- real geometry offset on GPU
