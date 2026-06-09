# Merge draws sharing same material/texture
class DrawCmd { int texture, firstIndex, count; }:
	func flush_batch(Batch& b) -> void:
		bindTexture(b.texture)
		drawIndexedInstanced(b.indices, b.cmds, b.cmdCount)  # <-- one draw, many quads
