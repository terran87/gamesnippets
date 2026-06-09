// Dynamic difficulty (e.g. Left 4 Dead style)
void Cdirector::Execute(float dt) {
    pressure += dt * (playersStressed ? 0.5f : -0.2f);
    if (pressure > threshold) spawnHorde();  // <-- pacing AI
}
