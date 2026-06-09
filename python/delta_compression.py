# Send only changed fields vs baseline
def send_delta(Player& p, Player& baseline):
    BitWriter w
    if p.pos != baseline.pos:  # <-- bit flags
            w.writeFlag(1); w.writeVec3(p.pos)
        else w.writeFlag(0)
