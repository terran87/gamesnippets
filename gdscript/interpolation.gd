# Smooth remote entities between snapshots
func interp(NetEntity& e, float renderTime) -> void:
	auto [a, b] = snapshotsAround(e, renderTime)
	float t = (renderTime - a.time) / (b.time - a.time)
	e.pos = lerp(a.pos, b.pos, t)  # <-- between past states
