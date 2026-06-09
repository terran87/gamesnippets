// Submit vertex/index data for a 3D mesh
struct Vertex { Float px, py, pz, nx, ny, nz, u, v; };
function drawMesh(const Vertex* verts, const uint32_t* indices, Int count) {
    bindVertexBuffer(verts);
    bindIndexBuffer(indices);
    setUniform("uMVP", model * view * proj);
    drawIndexed(count);  // <-- triangles from index buffer
}
