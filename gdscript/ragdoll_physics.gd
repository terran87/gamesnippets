# Constrained rigid bodies per bone
func ragdoll_step(Ragdoll& r, float dt) -> void:
	for bone in r.bones:
		for c in r.constraints:
			solveJoint(c)  # <-- hinge/ball joints between parts
