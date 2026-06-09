// One mesh, many transforms in instance buffer
struct Instance { mat4 model; vec4 tint; };
void UdrawInstanced::Run(Mesh& m, Instance* inst, int count) {
    bindInstanceBuffer(inst, count);
    drawIndexedInstanced(m.indexCount, count);  // <-- GPU repeats draw per instance
}
