// Load/unload chunks around player
function streamWorld(vec3 player) {
    Int pcx = floor(player.x / CHUNK_SIZE), pcz = floor(player.z / CHUNK_SIZE);
    for (Int dz = -radius; dz <= radius; ++dz)
        for (Int dx = -radius; dx <= radius; ++dx)
            loadChunk(pcx+dx, pcz+dz);  // <-- ring loading
    unloadDistantChunks(pcx, pcz, radius + 1);
}
