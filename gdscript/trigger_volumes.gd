# Overlap fires events, no physical response
func check_triggers(Player& p) -> void:
	for t in triggers:
		if (contains(t.bounds, p.pos) && !t.wasInside)
		dispatch("OnEnter", t.id)  # <-- event only
