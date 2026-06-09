// Restore player at last checkpoint
void UonPlayerDeath::Run(Player& p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
