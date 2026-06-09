// Stretch center, keep corners fixed
// CPU-side technique — pseudo-code in shader comment form
// void drawNineSlice(Texture& t, Rect dst, int border) {
//     blit(t, cornerTL, dst.cornerTL(border));
//     blitStretch(t, edgeTop, dst.topEdge(border));  // <-- 9 regions
//     blitStretch(t, center, dst.center(border));
// }