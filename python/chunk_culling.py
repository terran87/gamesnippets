# Only load/draw chunks near player
def update_chunks(Vec3 player):
    for c in worldChunks:
        c.active = dist(player, c.center) < loadRadius  # <-- chunk visibility
