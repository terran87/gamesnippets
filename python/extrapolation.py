# Guess motion when packet is late
def extrapolate(NetEntity& e, float dt):
    e.pos += e.vel * dt  # <-- dead reckoning
