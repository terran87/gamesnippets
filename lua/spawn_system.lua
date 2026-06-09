-- Timed/conditional enemy spawning
function spawnSystem(float dt) 
    spawnTimer -= dt;
    if (spawnTimer <= 0 && aliveCount < maxEnemies) 
        spawnAt(randomSpawnPoint());  -- <-- wave spawner
        spawnTimer = interval;
    
