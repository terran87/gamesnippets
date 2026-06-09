# Map 3D surface to 2D texture coordinates
func unwrap(Mesh& m) -> void:
	for chart in m.charts:
		lscmFlatten(chart, m.uvs)  # <-- least squares conformal map
