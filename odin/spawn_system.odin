// Timed/conditional enemy spawning
spawnSystem :: proc(f32 dt) {
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) {
        spawnAt(randomSpawnPoint());  // <-- wave spawner
        spawnTimer = interval;
    }
}
