// G-buffer pass then lighting pass
void CdeferredRender::Execute(Scene& s) {
    bindGBuffer();  // albedo, normal, depth
    for (auto& o : s.objects) {
    drawMesh(o);
}  // <-- geometry to G-buffer
    bindLightingTarget();
    for (auto& L : s.lights) {
        drawFullscreenQuad(L);
}  // <-- light accumulation from G-buffer
}
