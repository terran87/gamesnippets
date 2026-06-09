# Place props on terrain with rules
func scatter(Terrain& t, ScatterRule& rule) -> void:
	for p in poissonDisk(rule.radius, t.bounds:
		if (rule.accepts(t.height(p), t.slope(p)))
		spawn(rule.prefab, p, randomYaw())  # <-- trees/rocks placement
