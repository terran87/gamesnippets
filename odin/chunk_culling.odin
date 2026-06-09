// Only load/draw chunks near player
updateChunks :: proc(Vec3 player) {
    for &c in worldChunks {
        c.active = dist(player, c.center) < loadRadius;
}  // <-- chunk visibility
}
