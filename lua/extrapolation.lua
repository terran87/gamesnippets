-- Guess motion when packet is late
function extrapolate(NetEntity& e, float dt) 
    e.pos += e.vel * dt;  -- <-- dead reckoning
