// Only load/draw chunks near player
void updateChunks(Vec3 player) {
    foreach (var c in worldChunks) {
        c.active = dist(player, c.center) < loadRadius;
}  // <-- chunk visibility
}
