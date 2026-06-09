// Entity Component System — data-oriented
using Entity = u32;
struct Position { f32 x, y, z; };
ArrayList(Position) positions;
fn moveSystem(f32 dt) {
    for (positions) |*const| p {
    p.x += vel.x * dt;
}  // <-- systems iterate components
}
