// Submit vertex/index data for a 3D mesh
struct Vertex { f32 px, py, pz, nx, ny, nz, u, v; };
fn drawMesh(const &mut Vertex verts, const &mut u32 indices, i32 count) {
    bindVertexBuffer(verts);
    bindIndexBuffer(indices);
    setUniform("uMVP", model * view * proj);
    drawIndexed(count);  // <-- triangles from index buffer
}
