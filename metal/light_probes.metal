#include <metal_stdlib>
using namespace metal;

// Interpolate stored indirect lighting at probe positions
float3 sampleProbes(float3 pos, ProbeGrid& g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    float3 weights = trilinearWeights(pos, g);
    return blendProbeIrradiance(p, weights);  // <-- spatial GI lookup
}
