// Each object: bind material, apply all lights in one pass
void forwardPass(const Scene& scene) {
    for (auto& obj : scene.objects) {
        bindMaterial(obj.material);
        for (auto& light : scene.lights) {
            setLight(light);
}  // <-- per-object lighting in forward pass
        DrawMesh(obj.mesh);
    }
}