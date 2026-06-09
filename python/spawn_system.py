# Timed/conditional enemy spawning
def spawn_system(float dt):
    spawnTimer -= dt
    if spawnTimer <= 0  and  aliveCount < maxEnemies:
        spawnAt(randomSpawnPoint())  # <-- wave spawner
        spawnTimer = interval
