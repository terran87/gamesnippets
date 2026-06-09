// Stretch center, keep corners fixed
function drawNineSlice(Texture& t, Rect dst, Int border) {
    blit(t, cornerTL, dst.cornerTL(border));
    blitStretch(t, edgeTop, dst.topEdge(border));  // <-- 9 regions
    blitStretch(t, center, dst.center(border));
}
