cbuffer Constants : register(b0) { float4 params; };

// Exponential smoothing toward target
float3 smoothFollow(float3 current, float3 target, float smooth, float dt) {
    float t = 1.0f - exp(-smooth * dt);
    return float4(lerp(current, target, t), 1.0);  // <-- damped chase
}
