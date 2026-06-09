# Lights evaluated each frame in real time
func update_lights(Scene& s, float dt) -> void:
	for L in s.lights:
		L.intensity = computeAtRuntime(L, s)  # <-- no prebake
		shadeAll(s)
