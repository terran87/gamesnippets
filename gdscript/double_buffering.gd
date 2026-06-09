# Swap read/write buffers each frame
func swap(TransformBuffer& b) -> void:
	std::swap(b.read, b.write)  # <-- sim writes one, render reads other
