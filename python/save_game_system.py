# Serialize game state to save slot
def save_game(int slot, const GameState& gs):  # -> bool
    File f = openWrite(pathForSlot(slot))
    writeHeader(f, SAVE_MAGIC, VERSION)
    serialize(f, gs.player)
    serialize(f, gs.world)  # <-- full save
    return f.ok()
