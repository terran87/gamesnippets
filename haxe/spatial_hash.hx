// Hash world position to grid cell
Int cellKey(vec2 p, Float cellSize) {
    Int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    return cx * 73856093 ^ cy * 19349663;  // <-- fast spatial lookup
}
