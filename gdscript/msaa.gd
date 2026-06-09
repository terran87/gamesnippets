# Multisample render target smooths geometry edges
func setup_msaa(int samples) -> void:
	createRenderbuffer(msaaColor, samples)  # <-- 4x/8x subsamples
	createRenderbuffer(msaaDepth, samples)
	bindMSAAFramebuffer(msaaFBO)
