// Build geometry from code/rules
// CPU-side technique — pseudo-code in shader comment form
// Mesh generateSphere(int stacks, int slices) {
//     Mesh m;
//     for (int i = 0; i <= stacks; ++i)
//         for (int j = 0; j <= slices; ++j)
//             m.verts.push_back(spherePoint(i, j));  // <-- parametric surface
//     return m;
// }