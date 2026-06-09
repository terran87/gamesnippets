// Record draw commands, submit later
void Crecord::Execute(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
void Csubmit::Execute(CommandBuffer& cb) { gpuQueue.submit(cb); }
