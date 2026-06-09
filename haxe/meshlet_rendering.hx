// Draw mesh in GPU-friendly clusters
function drawMeshlets(Mesh& m) {
    for (ml in m.meshlets) {
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}
