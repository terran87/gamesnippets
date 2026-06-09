// Restore player at last checkpoint
function onPlayerDeath(Player& p) {
    p.pos = lastCheckpoint.pos;
    p.health = p.maxHealth;  // <-- respawn at marker
}
