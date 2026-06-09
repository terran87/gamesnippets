# Map temperature/moisture to biome type
def pick_biome(float temp, float moisture):  # -> Biome
    if temp < 0.2f:
        return TUNDRA
    if moisture < 0.3f:
        return DESERT
    if moisture > 0.7f:  # <-- 2D biome chart
        return FOREST
    return GRASSLAND
