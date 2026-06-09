// Stretch center, keep corners fixed
void CdrawNineSlice::Execute(Texture& t, Rect dst, int border) {
    blit(t, cornerTL, dst.cornerTL(border));
    blitStretch(t, edgeTop, dst.topEdge(border));  // <-- 9 regions
    blitStretch(t, center, dst.center(border));
}
