// Restore player at last checkpoint
onPlayerDeath :: proc(Player& p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
