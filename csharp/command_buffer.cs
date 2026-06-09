// Record draw commands, submit later
void record(ref CommandBuffer cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
void submit(ref CommandBuffer cb) { gpuQueue.submit(cb); }
