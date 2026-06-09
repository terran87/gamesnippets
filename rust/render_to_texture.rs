// Offscreen pass into FBO/texture
Texture renderShadowMap(&mut Light L, &mut Scene s) {
    bindFramebuffer(shadowFBO);
    setViewport(2048, 2048);
    renderFromLight(L, s);  // <-- scene drawn to texture, not screen
    return shadowFBO.colorAttachment;
}
