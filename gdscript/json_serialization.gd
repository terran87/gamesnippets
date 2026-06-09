# Human-readable config/save
func to_json(const Player& p, Json& j) -> void:
	j["health"] = p.health
	j["pos"] = {p.pos.x, p.pos.y, p.pos.z}  # <-- structured text
