// Load/unload chunks around player
fn streamWorld(Vec3 player) {
    i32 pcx = floor(player.x / CHUNK_SIZE), pcz = floor(player.z / CHUNK_SIZE);
    for (i32 dz = -radius; dz <= radius; ++dz)
        for (i32 dx = -radius; dx <= radius; ++dx)
            loadChunk(pcx+dx, pcz+dz);  // <-- ring loading
    unloadDistantChunks(pcx, pcz, radius + 1);
}
