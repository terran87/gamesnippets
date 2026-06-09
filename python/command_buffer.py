# Record draw commands, submit later
def record(CommandBuffer& cb):
    cb.bindPipeline(pbr)
    cb.bindVertexBuffer(vbo)
    cb.drawIndexed(indexCount)  # <-- deferred GPU submit
def submit(CommandBuffer& cb):
