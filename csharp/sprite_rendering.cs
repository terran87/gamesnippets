// Draw textured quads (sprites) at world positions
struct Sprite { float x, y, w, h; int textureId; };
void drawSprite(const ref Sprite s) {
    bindTexture(s.textureId);
    // vertex shader: position + UV
    setQuadVerts(s.x, s.y, s.w, s.h);  // <-- core: textured quad draw
    drawIndexed(6);
}
