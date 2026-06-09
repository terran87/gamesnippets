// Multisample render target smooths geometry edges
void UsetupMSAA::Run(int samples) {
    createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples);
    bindMSAAFramebuffer(msaaFBO);
}
