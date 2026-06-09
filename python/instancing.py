# One mesh, many transforms in instance buffer
class Instance:
    def draw_instanced(Mesh& m, Instance* inst, int count):
        bindInstanceBuffer(inst, count)
        drawIndexedInstanced(m.indexCount, count)  # <-- GPU repeats draw per instance
