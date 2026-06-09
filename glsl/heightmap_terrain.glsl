// Y from 2D height texture
// CPU-side technique — pseudo-code in shader comment form
// float terrainHeight(float x, float z) {
//     return heightmap[(int)z * w + (int)x] * heightScale;  // <-- sample height field
// }