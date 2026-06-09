// Only load/draw chunks near player
// CPU-side technique — pseudo-code in shader comment form
// void updateChunks(Vec3 player) {
//     for (auto& c : worldChunks) {
//         c.active = dist(player, c.center) < loadRadius;
// }  // <-- chunk visibility
// }