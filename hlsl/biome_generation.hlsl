// Map temperature/moisture to biome type
// CPU-side — pseudo HLSL comment form
// Biome pickBiome(float temp, float moisture) {
//     if (temp < 0.2f) return TUNDRA;
//     if (moisture < 0.3f) return DESERT;
//     if (moisture > 0.7f) return FOREST;  // <-- 2D biome chart
//     return GRASSLAND;
// }
