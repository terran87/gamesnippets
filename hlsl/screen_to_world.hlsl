cbuffer Constants : register(b0) { float4 params; };

// Unproject screen coords to world ray/point
float3 screenToWorld(float sx, float sy, float depth, mat4 invVP) {
    float4 ndc = { sx*2-1, 1-sy*2, depth*2-1, 1 };
    float4 w = invVP * ndc;
    return float4(w.xyz / w.w, 1.0);  // <-- inverse projection
}
