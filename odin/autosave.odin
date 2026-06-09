// Periodic background save
updateAutosave :: proc(f32 dt) {
    timer -= dt;
    if (timer <= 0) { saveGame(AUTOSAVE_SLOT, gameState); timer = interval; }  // <-- timed save
}
