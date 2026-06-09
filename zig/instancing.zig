// One mesh, many transforms in instance buffer
struct Instance { Mat4 model; Vec4 tint; };
fn drawInstanced(Mesh& m, *Instance inst, i32 count) {
    bindInstanceBuffer(inst, count);
    drawIndexedInstanced(m.indexCount, count);  // <-- GPU repeats draw per instance
}
