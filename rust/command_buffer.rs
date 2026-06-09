// Record draw commands, submit later
fn record(&mut CommandBuffer cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
fn submit(&mut CommandBuffer cb) { gpuQueue.submit(cb); }
