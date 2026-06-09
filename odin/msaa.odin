// Multisample render target smooths geometry edges
setupMSAA :: proc(int samples) {
    createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples);
    bindMSAAFramebuffer(msaaFBO);
}
