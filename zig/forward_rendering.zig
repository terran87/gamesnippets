// Each object: bind material, apply all lights in one pass
fn forwardPass(const Scene& scene) {
    for (scene.objects) |*const| obj {
        bindMaterial(obj.material);
        for (scene.lights) |*const| light {
            setLight(light);
}  // <-- per-object lighting in forward pass
        drawMesh(obj.mesh);
    }
}
