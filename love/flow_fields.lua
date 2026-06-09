-- Shared direction field toward goal
function buildFlowField(Grid& g, vec2 goal) 
    bfsDistances(g, goal);
    for _, cell in ipairs(g.cells) 
        cell.dir = towardLowestNeighbor(cell);
  -- <-- many units, one field
