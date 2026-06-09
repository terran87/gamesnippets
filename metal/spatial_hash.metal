#include <metal_stdlib>
using namespace metal;

// Hash world position to grid cell
int cellKey(float2 p, float cellSize) {
    int cx = floor(p.x / cellSize), cy = floor(p.y / cellSize);
    return cx * 73856093 ^ cy * 19349663;  // <-- fast spatial lookup
}
