cbuffer Constants : register(b0) { float4 params; };

// Blend cubemaps from nearby probes
float3 reflectionProbe(float3 pos, float3 R) {
    int a, b; float blend;
    selectProbes(pos, a, b, blend);
    return float4(lerp(texture(probes[a], R), texture(probes[b], R), blend), 1.0);  // <-- env blend
}
