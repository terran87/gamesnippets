// Multisample render target smooths geometry edges
function setupMSAA(Int samples) {
    createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples);
    bindMSAAFramebuffer(msaaFBO);
}
