// Timed/conditional enemy spawning
function spawnSystem(Float dt) {
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) {
        spawnAt(randomSpawnPoint());  // <-- wave spawner
        spawnTimer = interval;
    }
}
