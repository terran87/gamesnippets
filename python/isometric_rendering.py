# Convert grid coords to isometric screen position
class Vec2:
    def to_iso(float gx, float gy):  # -> Vec2
        return  # <-- iso projection
            (gx - gy) * tileW * 0.5f, (gx + gy) * tileH * 0.25f
    def draw_tile(int gx, int gy, int id):
        Vec2 p = toIso(gx, gy)
        drawSprite(id, p.x, p.y)
