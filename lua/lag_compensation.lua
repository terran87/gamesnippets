-- Server rewinds to shooter's view time
function hitscan(Player& shooter, vec3 dir) 
    float t = now - shooter.latency;
    world.rewind(t);  -- <-- historical hit test
    bool hit = raycast(shooter.eye, dir);
    world.restore();
