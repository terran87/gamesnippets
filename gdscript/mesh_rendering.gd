# Submit vertex/index data for a 3D mesh
class Vertex { float px, py, pz, nx, ny, nz, u, v; }:
	func draw_mesh(const Vertex* verts, const uint32_t* indices, int count) -> void:
		bindVertexBuffer(verts)
		bindIndexBuffer(indices)
		setUniform("uMVP", model * view * proj)
		drawIndexed(count)  # <-- triangles from index buffer
