// Heightmap mesh with LOD tiles
f32 heightAt(f32 x, f32 z) { return heightmap.sample(x, z); }
fn buildTerrainChunk(&mut Chunk c) {
    for (i32 z = 0; z < res; ++z)
        for (i32 x = 0; x < res; ++x)
            c.verts[i].y = heightAt(c.ox+x, c.oz+z);  // <-- displaced grid
    generateNormals(c);
}
