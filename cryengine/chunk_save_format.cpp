// Per-chunk world persistence
void CsaveChunk::Execute(int cx, int cz, const Chunk& c) {
    File f = open(fmt("world/%d_%d.chunk", cx, cz));
    f.write(c.blocks.data(), c.blocks.size());  // <-- modular world files
}
