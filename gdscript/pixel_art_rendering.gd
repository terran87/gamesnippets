# Nearest-neighbor sampling keeps crisp pixels
func setup_pixel_art_sampler() -> void:
	setTextureFilter(NEAREST, NEAREST)  # <-- no bilinear blur
	setTextureWrap(CLAMP, CLAMP)
  # In shader: texelFetch or sample at exact pixel centers
