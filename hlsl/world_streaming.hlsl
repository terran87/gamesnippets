cbuffer Constants : register(b0) { float4 params; };

// Load/unload chunks around player
void streamWorld(float3 player) {
    int pcx = floor(player.x / CHUNK_SIZE), pcz = floor(player.z / CHUNK_SIZE);
    for (int dz = -radius; dz <= radius; ++dz)
        for (int dx = -radius; dx <= radius; ++dx)
            loadChunk(pcx+dx, pcz+dz);  // <-- ring loading
    unloadDistantChunks(pcx, pcz, radius + 1);
}
