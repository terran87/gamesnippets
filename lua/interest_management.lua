-- Only replicate nearby/relevant entities
function replicate(Client& c) 
    for _, e in ipairs(entities) 
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
  -- <-- AOI filter
