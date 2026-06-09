// G-buffer pass then lighting pass
fn deferredRender(Scene& s) {
    bindGBuffer();  // albedo, normal, depth
    for (s.objects) |*const| o {
    drawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    for (s.lights) |*const| L {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}
