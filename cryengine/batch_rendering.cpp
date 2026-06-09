// Merge draws sharing same material/texture
struct DrawCmd { int texture, firstIndex, count; };
void CflushBatch::Execute(Batch& b) {
    bindTexture(b.texture);
    drawIndexedInstanced(b.indices, b.cmds, b.cmdCount);  // <-- one draw, many quads
}
