# Only load/draw chunks near player
func update_chunks(Vec3 player) -> void:
	for c in worldChunks:
		c.active = dist(player, c.center) < loadRadius  # <-- chunk visibility
