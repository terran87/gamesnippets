# Accumulate mouse delta into view angles
func mouse_look(Player& p, float dx, float dy) -> void:
	p.yaw   += dx * sensitivity
	p.pitch  = clamp(p.pitch - dy * sensitivity, -89.f, 89.f)  # <-- look
