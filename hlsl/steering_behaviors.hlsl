cbuffer Constants : register(b0) { float4 params; };

// Seek/flee/arrive steering forces
float3 seek(float3 pos, float3 target, float3 vel, float maxSpeed) {
    float3 desired = normalize(target - pos) * maxSpeed;
    return float4(desired - vel, 1.0);  // <-- steering = desired - current
}
