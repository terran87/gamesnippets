// Merge adjacent same-type voxel faces into quads
// CPU-side technique — pseudo-code in shader comment form
// void greedyMesh(Chunk& c) {
//     for (int axis = 0; axis < 3; ++axis)
//         for (each slice) {
//             if (sameBlock(a, b)) extendQuad();  // <-- merge coplanar faces
//             else emitQuad(mask);
//         }
// }