# One mesh, many transforms in instance buffer
class Instance { mat4 model; vec4 tint; }:
	func draw_instanced(Mesh& m, Instance* inst, int count) -> void:
		bindInstanceBuffer(inst, count)
		drawIndexedInstanced(m.indexCount, count)  # <-- GPU repeats draw per instance
