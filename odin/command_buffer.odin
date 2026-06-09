// Record draw commands, submit later
record :: proc(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
submit :: proc(CommandBuffer& cb) { gpuQueue.submit(cb); }
