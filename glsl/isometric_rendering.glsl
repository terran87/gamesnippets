// Convert grid coords to isometric screen position
// CPU-side technique — pseudo-code in shader comment form
// struct Vec2 { float x, y; };
// Vec2 toIso(float gx, float gy) {
//     return { (gx - gy) * tileW * 0.5f, (gx + gy) * tileH * 0.25f };  // <-- iso projection
// }
// void drawTile(int gx, int gy, int id) {
//   Vec2 p = toIso(gx, gy);
//   drawSprite(id, p.x, p.y);
// }