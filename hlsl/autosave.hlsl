// Periodic background save
// CPU-side — pseudo HLSL comment form
// void updateAutosave(float dt) {
//     timer -= dt;
//     if (timer <= 0) { saveGame(AUTOSAVE_SLOT, gameState); timer = interval; }  // <-- timed save
// }
