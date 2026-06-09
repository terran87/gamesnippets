// World divided into fixed-size chunks
// CPU-side — pseudo HLSL comment form
// Chunk& getChunk(int cx, int cz) {
//     uint64_t key = (uint64_t(cx) << 32) | (uint32_t)cz;
//     return chunkMap[key];  // <-- spatial partition
// }
