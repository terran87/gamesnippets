# Offscreen pass into FBO/texture
def render_shadow_map(Light& L, Scene& s):  # -> Texture
    bindFramebuffer(shadowFBO)
    setViewport(2048, 2048)
    renderFromLight(L, s)  # <-- scene drawn to texture, not screen
    return shadowFBO.colorAttachment
