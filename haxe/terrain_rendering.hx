// Heightmap mesh with LOD tiles
Float heightAt(Float x, Float z) { return heightmap.sample(x, z); }
function buildTerrainChunk(Chunk& c) {
    for (Int z = 0; z < res; ++z)
        for (Int x = 0; x < res; ++x)
            c.verts[i].y = heightAt(c.ox+x, c.oz+z);  // <-- displaced grid
    generateNormals(c);
}
