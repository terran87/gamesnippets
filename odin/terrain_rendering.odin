// Heightmap mesh with LOD tiles
f32 heightAt(f32 x, f32 z) { return heightmap.sample(x, z); }
buildTerrainChunk :: proc(Chunk& c) {
    for (int z = 0; z < res; ++z)
        for (int x = 0; x < res; ++x)
            c.verts[i].y = heightAt(c.ox+x, c.oz+z);  // <-- displaced grid
    generateNormals(c);
}
