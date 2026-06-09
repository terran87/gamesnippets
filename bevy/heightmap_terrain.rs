// Y from 2D height texture
f32 terrainHeight(f32 x, f32 z) {
    return heightmap[(int)z * w + (int)x] * heightScale;  // <-- sample height field
}
