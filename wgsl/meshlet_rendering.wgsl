// Draw mesh in GPU-friendly clusters
// CPU-side — pseudo WGSL comment form
// void drawMeshlets(Mesh& m) {
// for (auto& ml : m.meshlets)
// drawMeshlet(ml.vertexOffset, ml.triangleCount);  // <-- ~64-128 tri clusters
// }
