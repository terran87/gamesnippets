// World divided into fixed-size chunks
&mut Chunk getChunk(i32 cx, i32 cz) {
    uint64_t key = (uint64_t(cx) << 32) | (u32)cz;
    return chunkMap[key];  // <-- spatial partition
}
