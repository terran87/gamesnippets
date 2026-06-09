# Y from 2D height texture
def terrain_height(float x, float z):  # -> float
    return heightmap[(int)z * w + (int)x] * heightScale  # <-- sample height field
