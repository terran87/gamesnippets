// Each object: bind material, apply all lights in one pass
function forwardPass(const Scene& scene) {
    for (obj in scene.objects) {
        bindMaterial(obj.material);
        for (light in scene.lights) {
            setLight(light);
}  // <-- per-object lighting in forward pass
        drawMesh(obj.mesh);
    }
}
