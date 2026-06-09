// Heightmap mesh with LOD tiles
float heightAt(float x, float z) { return heightmap.sample(x, z); }
void CbuildTerrainChunk::Execute(Chunk& c) {
    for (int z = 0; z < res; ++z)
        for (int x = 0; x < res; ++x)
            c.verts[i].y = heightAt(c.ox+x, c.oz+z);  // <-- displaced grid
    generateNormals(c);
}
