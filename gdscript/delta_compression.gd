# Send only changed fields vs baseline
func send_delta(Player& p, Player& baseline) -> void:
	BitWriter w
	if (p.pos != baseline.pos) { w.writeFlag(1); w.writeVec3(p.pos); }  # <-- bit flags
	else w.writeFlag(0)
