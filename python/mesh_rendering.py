# Submit vertex/index data for a 3D mesh
class Vertex:
    def draw_mesh(const Vertex* verts, const uint32_t* indices, int count):
        bindVertexBuffer(verts)
        bindIndexBuffer(indices)
        setUniform("uMVP", model * view * proj)
        drawIndexed(count)  # <-- triangles from index buffer
