// Draw textured quads (sprites) at world positions
// CPU-side technique — pseudo-code in shader comment form
// struct Sprite { float x, y, w, h; int textureId; };
// void drawSprite(const Sprite& s) {
//     bindTexture(s.textureId);
    // vertex shader: position + UV
//     setQuadVerts(s.x, s.y, s.w, s.h);  // <-- core: textured quad draw
//     drawIndexed(6);
// }