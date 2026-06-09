# Rebasing world when player moves far from origin
func rebasing(Player& p, std::vector<Entity>& all) -> void:
	if (length(p.pos) > REBASE_THRESHOLD)
	vec3 offset = p.pos
	p.pos = {0,0,0}
	for e in all:  # <-- precision fix
