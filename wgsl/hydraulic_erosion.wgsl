@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Simulate water droplets carving terrain
void erode(f32* height, int w, int h, int drops) {
    for (int d = 0; d < drops; ++d) {
        Droplet drop = spawnRandom();
        while (drop.alive) {
            vec2<f32> grad = terrainGradient(height, drop.pos);
            drop.pos += grad * step;
            height[drop.pos] -= erosionRate;  // <-- carve valleys
        }
    }
}
