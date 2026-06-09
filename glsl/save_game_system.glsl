// Serialize game state to save slot
// CPU-side technique — pseudo-code in shader comment form
// bool saveGame(int slot, const GameState& gs) {
//     File f = openWrite(pathForSlot(slot));
//     writeHeader(f, SAVE_MAGIC, VERSION);
//     serialize(f, gs.player);
//     serialize(f, gs.world);  // <-- full save
//     return f.ok();
// }