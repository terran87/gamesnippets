// One mesh, many transforms in instance buffer
struct Instance { mat4 model; vec4 tint; };
function drawInstanced(Mesh& m, Instance* inst, Int count) {
    bindInstanceBuffer(inst, count);
    drawIndexedInstanced(m.indexCount, count);  // <-- GPU repeats draw per instance
}
