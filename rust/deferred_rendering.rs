// G-buffer pass then lighting pass
fn deferredRender(&mut Scene s) {
    bindGBuffer();  // albedo, normal, depth
    for o in &mut s.objects {
    drawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    for L in &mut s.lights {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}
