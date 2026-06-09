-- Pick action with highest utility score
Action* chooseAction(Agent& a) 
    Action* best = nullptr; float score = -1;
    for _, act in ipairs(a.actions) 
        float u = act.score(a);  -- hunger, distance, etc.
        if (u > score)  score = u; best = &act;   -- <-- utility pick
    
    return best;
