// Only emit faces adjacent to air/empty
// CPU-side technique — pseudo-code in shader comment form
// bool faceVisible(VoxelGrid& g, int x, int y, int z, int face) {
//     auto n = neighbor(x, y, z, face);
//     return g.get(n) == AIR;  // <-- hidden faces skipped
// }