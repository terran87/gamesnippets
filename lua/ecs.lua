-- Entity Component System — data-oriented
using Entity = uint32_t;
struct Position  float x, y, z; ;
std::vector<Position> positions;
function moveSystem(float dt) 
    for _, p in ipairs(positions) 
    p.x += vel.x * dt;
  -- <-- systems iterate components
