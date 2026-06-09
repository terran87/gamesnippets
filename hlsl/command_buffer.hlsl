// Record draw commands, submit later
// CPU-side — pseudo HLSL comment form
// void record(CommandBuffer& cb) {
//     cb.bindPipeline(pbr);
//     cb.bindVertexBuffer(vbo);
//     cb.drawIndexed(indexCount);  // <-- deferred GPU submit
// }
// void submit(CommandBuffer& cb) { gpuQueue.submit(cb); }
