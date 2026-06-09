// Nearest-neighbor sampling keeps crisp pixels
// CPU-side — pseudo WGSL comment form
// void setupPixelArtSampler() {
// setTextureFilter(NEAREST, NEAREST);  // <-- no bilinear blur
// setTextureWrap(CLAMP, CLAMP);
// }
// In shader: texelFetch or sample at exact pixel centers
