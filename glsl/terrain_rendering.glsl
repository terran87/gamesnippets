// Heightmap mesh with LOD tiles
// CPU-side technique — pseudo-code in shader comment form
// float heightAt(float x, float z) { return heightmap.sample(x, z); }
// void buildTerrainChunk(Chunk& c) {
//     for (int z = 0; z < res; ++z)
//         for (int x = 0; x < res; ++x)
//             c.verts[i].y = heightAt(c.ox+x, c.oz+z);  // <-- displaced grid
//     generateNormals(c);
// }