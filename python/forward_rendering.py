# Each object: bind material, apply all lights in one pass
def forward_pass(const Scene& scene):
    for obj in scene.objects:
        bindMaterial(obj.material)
        for light in scene.lights:
            setLight(light)  # <-- per-object lighting in forward pass
            drawMesh(obj.mesh)
