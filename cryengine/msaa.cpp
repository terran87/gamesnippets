// Multisample render target smooths geometry edges
void CsetupMSAA::Execute(int samples) {
    createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples);
    bindMSAAFramebuffer(msaaFBO);
}
