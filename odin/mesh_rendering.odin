// Submit vertex/index data for a 3D mesh
struct Vertex { f32 px, py, pz, nx, ny, nz, u, v; };
drawMesh :: proc(const Vertex* verts, const u32* indices, int count) {
    bindVertexBuffer(verts);
    bindIndexBuffer(indices);
    setUniform("uMVP", model * view * proj);
    drawIndexed(count);  // <-- triangles from index buffer
}
