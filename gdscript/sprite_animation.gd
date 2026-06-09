# Cycle frames from spritesheet by timer
func update_sprite_anim(SpriteAnim& a, float dt) -> void:
	a.timer += dt
	if (a.timer >= 1.0f / a.fps)
	a.frame = (a.frame + 1) % a.frameCount  # <-- advance sheet frame
	a.timer = 0
