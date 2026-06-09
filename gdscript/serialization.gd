# Save/load struct to binary stream
func serialize(Writer& w, const Player& p) -> void:
	w.write(p.health)
	w.write(p.pos)
	w.writeString(p.name)  # <-- field order matters
