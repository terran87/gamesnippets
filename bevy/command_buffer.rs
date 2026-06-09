// Record draw commands, submit later
fn record(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
fn submit(CommandBuffer& cb) { gpuQueue.submit(cb); }
