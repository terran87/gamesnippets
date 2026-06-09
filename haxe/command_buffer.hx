// Record draw commands, submit later
function record(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
function submit(CommandBuffer& cb) { gpuQueue.submit(cb); }
