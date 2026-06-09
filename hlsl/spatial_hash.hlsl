cbuffer Constants : register(b0) { float4 params; };

// Hash world position to grid cell
int cellKey(float2 p, float cellSize) {
    int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    return float4(cx * 73856093 ^ cy * 19349663, 1.0);  // <-- fast spatial lookup
}
