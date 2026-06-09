# Each object: bind material, apply all lights in one pass
func forward_pass(const Scene& scene) -> void:
	for obj in scene.objects:
		bindMaterial(obj.material)
		for light in scene.lights:
			setLight(light)  # <-- per-object lighting in forward pass
			drawMesh(obj.mesh)
