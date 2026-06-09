// Simulate water droplets carving terrain
fn erode(&mut f32 height, i32 w, i32 h, i32 drops) {
    for (i32 d = 0; d < drops; ++d) {
        Droplet drop = spawnRandom();
        while (drop.alive) {
            Vec2 grad = terrainGradient(height, drop.pos);
            drop.pos += grad * step;
            height[drop.pos] -= erosionRate;  // <-- carve valleys
        }
    }
}
