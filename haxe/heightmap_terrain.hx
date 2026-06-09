// Y from 2D height texture
Float terrainHeight(Float x, Float z) {
    return heightmap[(Int)z * w + (Int)x] * heightScale;  // <-- sample height field
}
