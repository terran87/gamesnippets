// Render to f32 buffer, values can exceed 1.0
setupHDR :: proc() {
    bindFramebuffer(hdrFBO);  // RGBA16F
    clearColor(0, 0, 0, 1);
    renderScene();  // <-- sun intensity 10.0 stored without clamp
}
