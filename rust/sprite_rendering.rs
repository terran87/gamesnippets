// Draw textured quads (sprites) at world positions
struct Sprite { f32 x, y, w, h; i32 textureId; };
fn drawSprite(const &mut Sprite s) {
    bindTexture(s.textureId);
    // vertex shader: position + UV
    setQuadVerts(s.x, s.y, s.w, s.h);  // <-- core: textured quad draw
    drawIndexed(6);
}
