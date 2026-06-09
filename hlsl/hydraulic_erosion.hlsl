cbuffer Constants : register(b0) { float4 params; };

// Simulate water droplets carving terrain
void erode(float* height, int w, int h, int drops) {
    for (int d = 0; d < drops; ++d) {
        Droplet drop = spawnRandom();
        while (drop.alive) {
            float2 grad = terrainGradient(height, drop.pos);
            drop.pos += grad * step;
            height[drop.pos] -= erosionRate;  // <-- carve valleys
        }
    }
}
