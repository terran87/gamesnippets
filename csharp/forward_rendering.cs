// Each object: bind material, apply all lights in one pass
void forwardPass(const ref Scene scene) {
    foreach (var obj in scene.objects) {
        bindMaterial(obj.material);
        foreach (var light in scene.lights) {
            setLight(light);
}  // <-- per-object lighting in forward pass
        drawMesh(obj.mesh);
    }
}
