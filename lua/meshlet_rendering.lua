-- Draw mesh in GPU-friendly clusters
function drawMeshlets(Mesh& m) 
    for _, ml in ipairs(m.meshlets) 
        drawMeshlet(ml.vertexOffset, ml.triangleCount);
  -- <-- ~64-128 tri clusters
