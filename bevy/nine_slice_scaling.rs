// Stretch center, keep corners fixed
fn drawNineSlice(Texture& t, Rect dst, int border) {
    blit(t, cornerTL, dst.cornerTL(border));
    blitStretch(t, edgeTop, dst.topEdge(border));  // <-- 9 regions
    blitStretch(t, center, dst.center(border));
}
