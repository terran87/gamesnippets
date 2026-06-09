// Only load/draw chunks near player
void UupdateChunks::Run(Vec3 player) {
    for (auto& c : worldChunks) {
        c.active = dist(player, c.center) < loadRadius;
}  // <-- chunk visibility
}
