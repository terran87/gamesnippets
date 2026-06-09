# Raycast down to place foot on ground
func foot_ik(Bone& foot, vec3 hint) -> void:
	Ray down(foot.worldPos, vec3(0,-1,0))
	if (Hit h = raycast(down))
	foot.worldPos.y = h.pos.y + footOffset  # <-- ground conform
