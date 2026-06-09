# Draw textured quads (sprites) at world positions
class Sprite:
    def draw_sprite(const Sprite& s):
        bindTexture(s.textureId)
        setQuadVerts(s.x, s.y, s.w, s.h)  # <-- core: textured quad draw
        drawIndexed(6)
