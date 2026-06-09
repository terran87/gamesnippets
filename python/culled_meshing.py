# Only emit faces adjacent to air/empty
def face_visible(VoxelGrid& g, int x, int y, int z, int face):  # -> bool
    auto n = neighbor(x, y, z, face)
    return g.get(n) == AIR  # <-- hidden faces skipped
