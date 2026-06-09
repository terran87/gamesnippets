# Draw cube/sphere at infinity with cubemap
func draw_skybox(Cubemap& sky, mat4 view) -> void:
	mat4 viewNoTrans = removeTranslation(view)
	bindCubemap(sky)
	drawCube(viewNoTrans * proj)  # <-- env map at max depth
