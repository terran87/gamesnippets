// Entity Component System — data-oriented
using Entity = uint32_t;
struct Position { Float x, y, z; };
Array<Position> positions;
function moveSystem(Float dt) {
    for (p in positions) {
    p.x += vel.x * dt;
}  // <-- systems iterate components
}
