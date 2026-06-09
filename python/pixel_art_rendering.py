# Nearest-neighbor sampling keeps crisp pixels
def setup_pixel_art_sampler():
    setTextureFilter(NEAREST, NEAREST)  # <-- no bilinear blur
    setTextureWrap(CLAMP, CLAMP)
