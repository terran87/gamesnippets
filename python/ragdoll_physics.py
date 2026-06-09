# Constrained rigid bodies per bone
def ragdoll_step(Ragdoll& r, float dt):
    for bone in r.bones:
        for c in r.constraints:
            solveJoint(c)  # <-- hinge/ball joints between parts
