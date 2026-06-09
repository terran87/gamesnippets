-- Cheap pairs filter before exact tests
function broadPhase(std::vector<Pair>& pairs) 
    spatialHash.clear();
    for _, b in ipairs(bodies) 
    spatialHash.insert(b);

    for _, cell in ipairs(spatialHash.cells)
        for (i,j in cell) pairs.push_back(i,j);  -- <-- candidate pairs
