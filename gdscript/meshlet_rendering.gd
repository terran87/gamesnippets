# Draw mesh in GPU-friendly clusters
func draw_meshlets(Mesh& m) -> void:
	for ml in m.meshlets:
		drawMeshlet(ml.vertexOffset, ml.triangleCount)  # <-- ~64-128 tri clusters
