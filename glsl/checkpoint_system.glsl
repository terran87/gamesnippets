// Restore player at last checkpoint
// CPU-side technique — pseudo-code in shader comment form
// void onPlayerDeath(Player& p) {
//     p.pos = lastCheckpoint.pos;
//     p.health = p.maxHealth;  // <-- respawn at marker
// }