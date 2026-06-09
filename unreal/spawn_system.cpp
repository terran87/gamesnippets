// Timed/conditional enemy spawning
void UspawnSystem::Run(float dt) {
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) {
        spawnAt(randomSpawnPoint());  // <-- wave spawner
        spawnTimer = interval;
    }
}
