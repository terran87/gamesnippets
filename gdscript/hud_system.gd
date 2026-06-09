# Overlay health, ammo, minimap
func draw_hud(Player& p) -> void:
	drawBar(10, 10, p.health / p.maxHealth)
	drawText(10, 40, std::to_string(p.ammo).c_str())
	drawMinimap(p.pos, world)  # <-- screen-space overlay
