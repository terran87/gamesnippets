// Entity Component System — data-oriented
using Entity = uint;
struct Position { float x, y, z; };
List<Position> positions;
void moveSystem(float dt) {
    foreach (var p in positions) {
    p.x += vel.x * dt;
}  // <-- systems iterate components
}
