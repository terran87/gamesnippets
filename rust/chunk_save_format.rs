// Per-chunk world persistence
fn saveChunk(i32 cx, i32 cz, const &mut Chunk c) {
    File f = open(fmt("world/%d_%d.chunk", cx, cz));
    f.write(c.blocks.data(), c.blocks.size());  // <-- modular world files
}
