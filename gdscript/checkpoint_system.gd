# Restore player at last checkpoint
func on_player_death(Player& p) -> void:
	p.pos = lastCheckpoint.pos
	p.health = p.maxHealth  # <-- respawn at marker
