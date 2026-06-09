-- Server authoritative simulation
function serverTick() 
    for _, c in ipairs(clients) 
    applyInput(c.input);

    simulate(world);
    broadcastSnapshot(world);  -- <-- server is source of truth
