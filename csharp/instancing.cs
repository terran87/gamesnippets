// One mesh, many transforms in instance buffer
struct Instance { Matrix4x4 model; Vector4 tint; };
void drawInstanced(ref Mesh m, Instance inst, int count) {
    bindInstanceBuffer(inst, count);
    drawIndexedInstanced(m.indexCount, count);  // <-- GPU repeats draw per instance
}
