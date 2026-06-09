// Timed/conditional enemy spawning
// CPU-side technique — pseudo-code in shader comment form
// void spawnSystem(float dt) {
//     spawnTimer -= dt;
//     if (spawnTimer <= 0 && aliveCount < maxEnemies) {
//         spawnAt(randomSpawnPoint());  // <-- wave spawner
//         spawnTimer = interval;
//     }
// }