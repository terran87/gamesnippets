// Timed/conditional enemy spawning
void spawnSystem(float dt) {
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) {
        spawnAt(randomSpawnPoint());  // <-- wave spawner
        spawnTimer = interval;
    }
}
