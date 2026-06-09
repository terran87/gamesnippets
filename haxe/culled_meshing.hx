// Only emit faces adjacent to air/empty
Bool faceVisible(VoxelGrid& g, Int x, Int y, Int z, Int face) {
    auto n = neighbor(x, y, z, face);
    return g.get(n) == AIR;  // <-- hidden faces skipped
}
