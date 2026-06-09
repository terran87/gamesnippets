-- Rebasing world when player moves far from origin
function rebasing(Player& p, std::vector<Entity>& all) 
    if (length(p.pos) > REBASE_THRESHOLD) 
        vec3 offset = p.pos;
        p.pos = 0,0,0;
        for _, e in ipairs(all) 
    e.pos -= offset;
  -- <-- precision fix
    
