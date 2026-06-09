// Stretch center, keep corners fixed
fn drawNineSlice(&mut Texture t, Rect dst, i32 border) {
    blit(t, cornerTL, dst.cornerTL(border));
    blitStretch(t, edgeTop, dst.topEdge(border));  // <-- 9 regions
    blitStretch(t, center, dst.center(border));
}
