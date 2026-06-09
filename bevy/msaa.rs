// Multisample render target smooths geometry edges
fn setupMSAA(int samples) {
    createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples);
    bindMSAAFramebuffer(msaaFBO);
}
