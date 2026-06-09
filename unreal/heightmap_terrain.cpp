// Y from 2D height texture
float terrainHeight(float x, float z) {
    return heightmap[(int)z * w + (int)x] * heightScale;  // <-- sample height field
}
