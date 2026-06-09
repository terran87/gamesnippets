# Velocity then position (common in games)
func semi_implicit_euler(Body& b, float dt) -> void:
	b.vel += b.accel * dt
	b.pos += b.vel * dt  # <-- symplectic Euler
