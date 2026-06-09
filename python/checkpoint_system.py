# Restore player at last checkpoint
def on_player_death(Player& p):
    p.pos = lastCheckpoint.pos
    p.health = p.maxHealth  # <-- respawn at marker
