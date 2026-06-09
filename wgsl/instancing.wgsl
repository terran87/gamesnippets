@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// One mesh, many transforms in instance buffer
struct Instance { mat4 model; vec4<f32> tint; };
void drawInstanced(Mesh& m, Instance* inst, int count) {
    bindInstanceBuffer(inst, count);
    drawIndexedInstanced(m.indexCount, count);  // <-- GPU repeats draw per instance
}
