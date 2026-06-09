// G-buffer pass then lighting pass
// CPU-side technique — pseudo-code in shader comment form
// void deferredRender(Scene& s) {
//     bindGBuffer();  // albedo, normal, depth
//     for (auto& o : s.objects) {
//     drawMesh(o);
// }  // <-- geometry to G-buffer
//     bindLightingTarget();
//     for (auto& L : s.lights) {
//         drawFullscreenQuad(L);
// }  // <-- light accumulation from G-buffer
// }