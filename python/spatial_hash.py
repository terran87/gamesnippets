# Hash world position to grid cell
def cell_key(vec2 p, float cellSize):  # -> int
    int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize)
    return cx * 73856093 ^ cy * 19349663  # <-- fast spatial lookup
