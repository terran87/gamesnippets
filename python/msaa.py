# Multisample render target smooths geometry edges
def setup_msaa(int samples):
    createRenderbuffer(msaaColor, samples)  # <-- 4x/8x subsamples
    createRenderbuffer(msaaDepth, samples)
    bindMSAAFramebuffer(msaaFBO)
