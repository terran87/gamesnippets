// Hash world position to grid cell
i32 cellKey(Vec2 p, f32 cellSize) {
    i32 cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    return cx * 73856093 ^ cy * 19349663;  // <-- fast spatial lookup
}
