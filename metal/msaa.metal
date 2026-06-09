// Multisample render target smooths geometry edges
// CPU-side — pseudo Metal comment form
// void setupMSAA(int samples) {
// createRenderbuffer(msaaColor, samples);  // <-- 4x/8x subsamples
// createRenderbuffer(msaaDepth, samples);
// bindMSAAFramebuffer(msaaFBO);
// }
