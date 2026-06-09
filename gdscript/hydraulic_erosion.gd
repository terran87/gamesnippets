# Simulate water droplets carving terrain
func erode(float* height, int w, int h, int drops) -> void:
	for (int d = 0; d < drops; ++d)
	Droplet drop = spawnRandom()
	while (drop.alive)
	vec2 grad = terrainGradient(height, drop.pos)
	drop.pos += grad * step
	height[drop.pos] -= erosionRate  # <-- carve valleys
