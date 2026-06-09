// Only emit faces adjacent to air/empty
bool faceVisible(&mut VoxelGrid g, i32 x, i32 y, i32 z, i32 face) {
    auto n = neighbor(x, y, z, face);
    return g.get(n) == AIR;  // <-- hidden faces skipped
}
