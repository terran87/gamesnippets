# Draw textured quads (sprites) at world positions
class Sprite { float x, y, w, h; int textureId; }:
	func draw_sprite(const Sprite& s) -> void:
		bindTexture(s.textureId)
		  # vertex shader: position + UV
		setQuadVerts(s.x, s.y, s.w, s.h)  # <-- core: textured quad draw
		drawIndexed(6)
