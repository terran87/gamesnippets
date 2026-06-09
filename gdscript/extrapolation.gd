# Guess motion when packet is late
func extrapolate(NetEntity& e, float dt) -> void:
	e.pos += e.vel * dt  # <-- dead reckoning
