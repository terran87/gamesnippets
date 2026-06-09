// Each object: bind material, apply all lights in one pass
fn forwardPass(const &mut Scene scene) {
    for obj in &mut scene.objects {
        bindMaterial(obj.material);
        for light in &mut scene.lights {
            setLight(light);
}  // <-- per-object lighting in forward pass
        drawMesh(obj.mesh);
    }
}
