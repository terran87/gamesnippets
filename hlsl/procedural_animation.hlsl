cbuffer Constants : register(b0) { float4 params; };

// Code-driven motion (e.g. sine bob)
float3 proceduralBob(float time, float amp) {
    return float4({ 0, sin(time * 6.28f) * amp, 0 }, 1.0);  // <-- math replaces keyframes
}
