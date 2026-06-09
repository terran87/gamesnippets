// Simulate water droplets carving terrain
function erode(Float* height, Int w, Int h, Int drops) {
    for (Int d = 0; d < drops; ++d) {
        Droplet drop = spawnRandom();
        while (drop.alive) {
            vec2 grad = terrainGradient(height, drop.pos);
            drop.pos += grad * step;
            height[drop.pos] -= erosionRate;  // <-- carve valleys
        }
    }
}
