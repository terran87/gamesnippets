#version 330 core

// Hash world position to grid cell
int cellKey(vec2 p, float cellSize) {
    int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    fragColor = vec4(cx * 73856093 ^ cy * 19349663, 1.0);  // <-- fast spatial lookup
}
