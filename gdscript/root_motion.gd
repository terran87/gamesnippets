# Animation displacement drives character position
func apply_root_motion(Character& c, Pose& p) -> void:
	vec3 delta = p.rootDelta  # extracted from hip bone animation
	c.position += c.rotation * delta  # <-- anim moves body
