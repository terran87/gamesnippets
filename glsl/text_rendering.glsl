// Glyph quads from font atlas
// CPU-side technique — pseudo-code in shader comment form
// void drawText(const char* s, float x, float y) {
//     for (; *s; ++s) {
//         Glyph g = font.glyphs[*s];
//         drawQuad(x + g.xoff, y + g.yoff, g.w, g.h, g.u0, g.v0, g.u1, g.v1);  // <-- atlas glyph
//         x += g.advance;
//     }
// }