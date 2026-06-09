# Periodic background save
func update_autosave(float dt) -> void:
	timer -= dt
	if (timer <= 0) { saveGame(AUTOSAVE_SLOT, gameState); timer = interval; }  # <-- timed save
