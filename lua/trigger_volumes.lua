-- Overlap fires events, no physical response
function checkTriggers(Player& p) 
    for _, t in ipairs(triggers) 
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
  -- <-- event only
