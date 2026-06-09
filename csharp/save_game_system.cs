// Serialize game state to save slot
bool saveGame(int slot, const ref GameState gs) {
    File f = openWrite(pathForSlot(slot));
    writeHeader(f, SAVE_MAGIC, VERSION);
    serialize(f, gs.player);
    serialize(f, gs.world);  // <-- full save
    return f.ok();
}
