-- Periodic background save
function updateAutosave(float dt) 
    timer -= dt;
    if (timer <= 0)  saveGame(AUTOSAVE_SLOT, gameState); timer = interval;   -- <-- timed save
