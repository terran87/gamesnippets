# Nested LOD rings around camera
func update_clipmaps(vec3 cam) -> void:
	for (int ring = 0; ring < levels; ++ring)
	clipmap[ring].center = snapToGrid(cam, ringScale(ring))  # <-- concentric LOD
