// Draw mesh in GPU-friendly clusters
fn drawMeshlets(Mesh& m) {
    for (m.meshlets) |*const| ml {
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}
