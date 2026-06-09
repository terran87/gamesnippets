# Camera behind and above target
func update_third_person(Camera& c, Entity& target) -> void:
	vec3 offset = target.rot * vec3(0, 2, -5)
	c.pos = target.pos + offset
	c.view = lookAt(c.pos, target.pos + vec3(0,1,0), up)  # <-- orbit offset
