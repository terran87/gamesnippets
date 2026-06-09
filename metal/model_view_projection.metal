#include <metal_stdlib>
using namespace metal;

// Object -> world -> view -> clip
mat4 mvp(mat4 model, mat4 view, mat4 proj) {
    return proj * view * model;  // <-- standard transform chain
}
float4 clip = mvp * float4(localPos, 1);
