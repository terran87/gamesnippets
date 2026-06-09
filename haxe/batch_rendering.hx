// Merge draws sharing same material/texture
struct DrawCmd { Int texture, firstIndex, count; };
function flushBatch(Batch& b) {
    bindTexture(b.texture);
    drawIndexedInstanced(b.indices, b.cmds, b.cmdCount);  // <-- one draw, many quads
}
