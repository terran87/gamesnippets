// Offscreen pass into FBO/texture
Texture renderShadowMap(ref Light L, ref Scene s) {
    bindFramebuffer(shadowFBO);
    setViewport(2048, 2048);
    renderFromLight(L, s);  // <-- scene drawn to texture, not screen
    return shadowFBO.colorAttachment;
}
