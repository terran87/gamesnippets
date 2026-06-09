// Map 3D surface to 2D texture coordinates
// CPU-side technique — pseudo-code in shader comment form
// void unwrap(Mesh& m) {
//     for (auto& chart : m.charts) {
//         lscmFlatten(chart, m.uvs);
// }  // <-- least squares conformal map
// }