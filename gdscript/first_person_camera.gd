# Camera at eye position, yaw/pitch rotation
func update_fps(Camera& c, float yaw, float pitch) -> void:
	c.pos = player.eyePos
	c.forward = fromYawPitch(yaw, pitch)  # <-- look direction
	c.view = lookAt(c.pos, c.pos + c.forward, up)
