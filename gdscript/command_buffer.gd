# Record draw commands, submit later
func record(CommandBuffer& cb) -> void:
	cb.bindPipeline(pbr)
	cb.bindVertexBuffer(vbo)
	cb.drawIndexed(indexCount)  # <-- deferred GPU submit
func submit(CommandBuffer& cb) { gpuQueue.submit(cb); }) -> void:
