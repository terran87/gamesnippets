// Restore player at last checkpoint
fn onPlayerDeath(Player& p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
