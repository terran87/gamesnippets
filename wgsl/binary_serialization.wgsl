@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Compact binary read/write
void writeVec3(std::ostream& o, vec3<f32> v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
