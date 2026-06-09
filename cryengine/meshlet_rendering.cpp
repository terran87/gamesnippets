// Draw mesh in GPU-friendly clusters
void CdrawMeshlets::Execute(Mesh& m) {
    for (auto& ml : m.meshlets) {
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}
