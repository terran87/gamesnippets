// Record draw commands, submit later
void Urecord::Run(CommandBuffer& cb) {
    cb.bindPipeline(pbr);
    cb.bindVertexBuffer(vbo);
    cb.drawIndexed(indexCount);  // <-- deferred GPU submit
}
void Usubmit::Run(CommandBuffer& cb) { gpuQueue.submit(cb); }
