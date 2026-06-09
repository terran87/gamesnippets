# Server rewinds to shooter's view time
func hitscan(Player& shooter, vec3 dir) -> void:
	float t = now - shooter.latency
	world.rewind(t)  # <-- historical hit test
	bool hit = raycast(shooter.eye, dir)
	world.restore()
