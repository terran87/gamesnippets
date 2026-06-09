-- Frame-rate independent movement
function update(float dt) 
    player.pos += player.vel * dt;  -- <-- units per second, not per frame
    animTime += dt;
