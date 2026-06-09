// G-buffer pass then lighting pass
function deferredRender(Scene& s) {
    bindGBuffer();  // albedo, normal, depth
    for (o in s.objects) {
    drawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    for (L in s.lights) {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}
