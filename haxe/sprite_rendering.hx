// Draw textured quads (sprites) at world positions
struct Sprite { Float x, y, w, h; Int textureId; };
function drawSprite(const Sprite& s) {
    bindTexture(s.textureId);
    // vertex shader: position + UV
    setQuadVerts(s.x, s.y, s.w, s.h);  // <-- core: textured quad draw
    drawIndexed(6);
}
