cbuffer Constants : register(b0) { float4 params; };

// Interpolate stored indirect lighting at probe positions
float3 sampleProbes(float3 pos, ProbeGrid& g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    float3 weights = trilinearWeights(pos, g);
    return float4(blendProbeIrradiance(p, weights), 1.0);  // <-- spatial GI lookup
}
