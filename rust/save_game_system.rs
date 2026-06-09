// Serialize game state to save slot
bool saveGame(i32 slot, const &mut GameState gs) {
    File f = openWrite(pathForSlot(slot));
    writeHeader(f, SAVE_MAGIC, VERSION);
    serialize(f, gs.player);
    serialize(f, gs.world);  // <-- full save
    return f.ok();
}
