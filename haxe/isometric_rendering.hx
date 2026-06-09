// Convert grid coords to isometric screen position
struct Vec2 { Float x, y; };
Vec2 toIso(Float gx, Float gy) {
    return { (gx - gy) * tileW * 0.5f, (gx + gy) * tileH * 0.25f };  // <-- iso projection
}
function drawTile(Int gx, Int gy, Int id) {
  Vec2 p = toIso(gx, gy);
  drawSprite(id, p.x, p.y);
}
