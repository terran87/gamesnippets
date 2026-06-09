// Only emit faces adjacent to air/empty
// CPU-side — pseudo Metal comment form
// bool faceVisible(VoxelGrid& g, int x, int y, int z, int face) {
// auto n = neighbor(x, y, z, face);
// return g.get(n) == AIR;  // <-- hidden faces skipped
// }
