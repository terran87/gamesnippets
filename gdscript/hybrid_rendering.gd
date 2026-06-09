# Opaque deferred, transparent forward
func hybrid_render(Scene& s) -> void:
	deferredOpaquePass(s)  # <-- bulk geometry via G-buffer
	forwardTransparentPass(s)  # <-- alpha/sort for glass, particles
