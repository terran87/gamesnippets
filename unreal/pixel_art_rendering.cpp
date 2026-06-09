// Nearest-neighbor sampling keeps crisp pixels
void UsetupPixelArtSampler::Run() {
    setTextureFilter(NEAREST, NEAREST);  // <-- no bilinear blur
    setTextureWrap(CLAMP, CLAMP);
}
// In shader: texelFetch or sample at exact pixel centers
