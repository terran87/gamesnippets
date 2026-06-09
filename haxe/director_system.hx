// Dynamic difficulty (e.g. Left 4 Dead style)
function director(Float dt) {
    pressure += dt * (playersStressed ? 0.5f : -0.2f);
    if (pressure > threshold) spawnHorde();  // <-- pacing AI
}
