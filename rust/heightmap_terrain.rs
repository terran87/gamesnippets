// Y from 2D height texture
f32 terrainHeight(f32 x, f32 z) {
    return heightmap[(i32)z * w + (i32)x] * heightScale;  // <-- sample height field
}
