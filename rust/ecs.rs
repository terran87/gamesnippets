// Entity Component System — data-oriented
type Entity = u32;
struct Position { f32 x, y, z; };
Vec<Position> positions;
fn moveSystem(f32 dt) {
    for p in &mut positions {
    p.x += vel.x * dt;
}  // <-- systems iterate components
}
