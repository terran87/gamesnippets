// Draw mesh in GPU-friendly clusters
void DrawMeshlets(Mesh& m) {
    for (auto& ml : m.meshlets) {
        DrawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}