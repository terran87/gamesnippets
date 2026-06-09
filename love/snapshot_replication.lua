-- Periodic full/partial world state broadcast
function broadcastSnapshot() 
    Snapshot snap;
    for _, e in ipairs(entities) 
    snap.add(e.id, e.pos, e.vel);

    for _, c in ipairs(clients) 
    c.send(snap.serialize());
  -- <-- state snapshot
