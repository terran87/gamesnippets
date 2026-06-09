// Merge draws sharing same material/texture
// CPU-side — pseudo WGSL comment form
// struct DrawCmd { int texture, firstIndex, count; };
// void flushBatch(Batch& b) {
// bindTexture(b.texture);
// drawIndexedInstanced(b.indices, b.cmds, b.cmdCount);  // <-- one draw, many quads
// }
