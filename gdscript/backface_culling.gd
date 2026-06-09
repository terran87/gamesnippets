# GPU discards triangles facing away
func setup_backface_culling() -> void:
	enableCullFace(GL_BACK)  # <-- winding order determines front face
	glFrontFace(GL_CCW)
