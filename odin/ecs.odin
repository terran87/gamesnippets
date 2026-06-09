// Entity Component System — data-oriented
Position :: struct { x, y, z: f32 }
positions: [dynamic]Position

move_system :: proc(dt: f32) {
    for &p in positions {
        p.x += vel.x * dt  // <-- systems iterate components
    }
}
