// Restore player at last checkpoint
void ConPlayerDeath::Execute(Player& p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
