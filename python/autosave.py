# Periodic background save
def update_autosave(float dt):
    timer -= dt
    if timer <= 0:  # <-- timed save
            saveGame(AUTOSAVE_SLOT, gameState); timer = interval
