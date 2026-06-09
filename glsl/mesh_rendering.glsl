// Submit vertex/index data for a 3D mesh
// CPU-side technique — pseudo-code in shader comment form
// struct Vertex { float px, py, pz, nx, ny, nz, u, v; };
// void drawMesh(const Vertex* verts, const uint32_t* indices, int count) {
//     bindVertexBuffer(verts);
//     bindIndexBuffer(indices);
//     setUniform("uMVP", model * view * proj);
//     drawIndexed(count);  // <-- triangles from index buffer
// }