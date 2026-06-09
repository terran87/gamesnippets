-- Only load/draw chunks near player
function updateChunks(Vec3 player) 
    for _, c in ipairs(worldChunks) 
        c.active = dist(player, c.center) < loadRadius;
  -- <-- chunk visibility
