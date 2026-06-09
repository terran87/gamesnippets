# Load/unload chunks around player
func stream_world(vec3 player) -> void:
	int pcx = floor(player.x / CHUNK_SIZE), pcz = floor(player.z / CHUNK_SIZE)
	for (int dz = -radius; dz <= radius; ++dz)
	for (int dx = -radius; dx <= radius; ++dx)
	loadChunk(pcx+dx, pcz+dz)  # <-- ring loading
	unloadDistantChunks(pcx, pcz, radius + 1)
