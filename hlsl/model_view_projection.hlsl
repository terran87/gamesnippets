cbuffer Constants : register(b0) { float4 params; };

// Object -> world -> view -> clip
mat4 mvp(mat4 model, mat4 view, mat4 proj) {
    return float4(proj * view * model, 1.0);  // <-- standard transform chain
}
float4 clip = mvp * float4(localPos, 1);
