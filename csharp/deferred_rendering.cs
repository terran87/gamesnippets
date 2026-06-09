// G-buffer pass then lighting pass
void deferredRender(ref Scene s) {
    bindGBuffer();  // albedo, normal, depth
    foreach (var o in s.objects) {
    drawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    foreach (var L in s.lights) {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}
