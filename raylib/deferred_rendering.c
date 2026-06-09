// G-buffer pass then lighting pass
void deferredRender(Scene& s) {
    bindGBuffer();  // albedo, normal, depth
    for (auto& o : s.objects) {
    DrawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    for (auto& L : s.lights) {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}