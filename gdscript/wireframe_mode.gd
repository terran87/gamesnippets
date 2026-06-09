# Rasterize triangle edges only
func enable_wireframe() -> void:
	glPolygonMode(GL_FRONT_AND_BACK, GL_LINE)  # <-- see mesh topology
