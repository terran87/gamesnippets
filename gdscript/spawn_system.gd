# Timed/conditional enemy spawning
func spawn_system(float dt) -> void:
	spawnTimer -= dt
	if (spawnTimer <= 0 && aliveCount < maxEnemies)
	spawnAt(randomSpawnPoint())  # <-- wave spawner
	spawnTimer = interval
