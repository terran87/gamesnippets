cbuffer Constants : register(b0) { float4 params; };

// Vertex shader applies bone weights
float4 gpuSkin(mat4 bones[64], ivec4 idx, float4 w, float3 pos) {
    float4 p = float4(0);
    for (int i = 0; i < 4; ++i)
        p += bones[idx[i]] * float4(pos, 1) * w[i];  // <-- on-GPU skinning
    return float4(p, 1.0);
}
