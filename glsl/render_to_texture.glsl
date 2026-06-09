// Offscreen pass into FBO/texture
// CPU-side technique — pseudo-code in shader comment form
// Texture renderShadowMap(Light& L, Scene& s) {
//     bindFramebuffer(shadowFBO);
//     setViewport(2048, 2048);
//     renderFromLight(L, s);  // <-- scene drawn to texture, not screen
//     return shadowFBO.colorAttachment;
// }