// Draw mesh in GPU-friendly clusters
void drawMeshlets(Mesh& m) {
    foreach (var ml in m.meshlets) {
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}
