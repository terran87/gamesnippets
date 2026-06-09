// Convert grid coords to isometric screen position
struct Vec2 { f32 x, y; };
Vec2 toIso(f32 gx, f32 gy) {
    return { (gx - gy) * tileW * 0.5f, (gx + gy) * tileH * 0.25f };  // <-- iso projection
}
drawTile :: proc(int gx, int gy, int id) {
  Vec2 p = toIso(gx, gy);
  drawSprite(id, p.x, p.y);
}
