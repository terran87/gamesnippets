// Timed/conditional enemy spawning
fn spawnSystem(f32 dt) {
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) {
        spawnAt(randomSpawnPoint());  // <-- wave spawner
        spawnTimer = interval;
    }
}
