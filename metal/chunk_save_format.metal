// Per-chunk world persistence
// CPU-side — pseudo Metal comment form
// void saveChunk(int cx, int cz, const Chunk& c) {
// File f = open(fmt("world/%d_%d.chunk", cx, cz));
// f.write(c.blocks.data(), c.blocks.size());  // <-- modular world files
// }
