// Restore player at last checkpoint
void onPlayerDeath(ref Player p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
