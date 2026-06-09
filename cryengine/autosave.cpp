// Periodic background save
void CupdateAutosave::Execute(float dt) {
    timer -= dt;
    if (timer <= 0) { saveGame(AUTOSAVE_SLOT, gameState); timer = interval; }  // <-- timed save
}
