// Merge draws sharing same material/texture
struct DrawCmd { int texture, firstIndex, count; };
flushBatch :: proc(Batch& b) {
    bindTexture(b.texture);
    drawIndexedInstanced(b.indices, b.cmds, b.cmdCount);  // <-- one draw, many quads
}
