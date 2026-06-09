# WASD + mouse fly camera (debug)
func fly_camera(Camera& c, Input& in, float dt) -> void:
	c.pos += c.forward * in.moveZ * speed * dt
	c.pos += c.right   * in.moveX * speed * dt  # <-- unconstrained movement
	c.yaw += in.mouseDX * sens
	c.pitch += in.mouseDY * sens
