// Frame-rate independent movement
// CPU-side technique — pseudo-code in shader comment form
// void update(float dt) {
//     player.pos += player.vel * dt;  // <-- units per second, not per frame
//     animTime += dt;
// }