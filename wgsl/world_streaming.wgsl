@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Load/unload chunks around player
void streamWorld(vec3<f32> player) {
    int pcx = floor(player.x / CHUNK_SIZE), pcz = floor(player.z / CHUNK_SIZE);
    for (int dz = -radius; dz <= radius; ++dz)
        for (int dx = -radius; dx <= radius; ++dx)
            loadChunk(pcx+dx, pcz+dz);  // <-- ring loading
    unloadDistantChunks(pcx, pcz, radius + 1);
}
