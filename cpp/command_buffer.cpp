// Record draw commands, submit later
void record(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
void submit(CommandBuffer& cb) { gpuQueue.submit(cb); }
