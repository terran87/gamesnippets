// Only load/draw chunks near player
fn updateChunks(Vec3 player) {
    for (worldChunks) |*const| c {
        c.active = dist(player, c.center) < loadRadius;
}  // <-- chunk visibility
}
