// Merge draws sharing same material/texture
struct DrawCmd { i32 texture, firstIndex, count; };
fn flushBatch(&mut Batch b) {
    bindTexture(b.texture);
    drawIndexedInstanced(b.indices, b.cmds, b.cmdCount);  // <-- one draw, many quads
}
