// World divided into fixed-size chunks
Chunk& getChunk(Int cx, Int cz) {
    uint64_t key = (uint64_t(cx) << 32) | (uint32_t)cz;
    return chunkMap[key];  // <-- spatial partition
}
