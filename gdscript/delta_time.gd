# Frame-rate independent movement
func update(float dt) -> void:
	player.pos += player.vel * dt  # <-- units per second, not per frame
	animTime += dt
