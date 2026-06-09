// Simulate water droplets carving terrain
erode :: proc(f32* height, int w, int h, int drops) {
    for (int d = 0; d < drops; ++d) {
        Droplet drop = spawnRandom();
        while (drop.alive) {
            vec2 grad = terrainGradient(height, drop.pos);
            drop.pos += grad * step;
            height[drop.pos] -= erosionRate;  // <-- carve valleys
        }
    }
}
