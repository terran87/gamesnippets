# Raycast down to place foot on ground
def foot_ik(Bone& foot, vec3 hint):
    def down(foot.worldPos, vec3(0,-1,0)):  # -> Ray
        if Hit h = raycast(down):
            foot.worldPos.y = h.pos.y + footOffset  # <-- ground conform
