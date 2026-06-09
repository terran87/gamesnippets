#include <metal_stdlib>
using namespace metal;

// Blend cubemaps from nearby probes
float3 reflectionProbe(float3 pos, float3 R) {
    int a, b; float blend;
    selectProbes(pos, a, b, blend);
    return mix(texture(probes[a], R), texture(probes[b], R), blend);  // <-- env blend
}
