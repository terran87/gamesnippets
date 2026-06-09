// World divided into fixed-size chunks
ref Chunk getChunk(int cx, int cz) {
    uint64_t key = (uint64_t(cx) << 32) | (uint)cz;
    return chunkMap[key];  // <-- spatial partition
}
