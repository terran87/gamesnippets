// Glyph quads from font atlas
function drawText(const char* s, Float x, Float y) {
    for (; *s; ++s) {
        Glyph g = font.glyphs[*s];
        drawQuad(x + g.xoff, y + g.yoff, g.w, g.h, g.u0, g.v0, g.u1, g.v1);  // <-- atlas glyph
        x += g.advance;
    }
}
