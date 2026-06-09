// Draw mesh in GPU-friendly clusters
fn drawMeshlets(Mesh& m) {
    for ml in &mut m.meshlets {
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
}  // <-- ~64-128 tri clusters
}
