// Interpolate stored indirect lighting at probe positions
vec3 sampleProbes(vec3 pos, ProbeGrid& g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    vec3 weights = trilinearWeights(pos, g);
    return blendProbeIrradiance(p, weights);  // <-- spatial GI lookup
}
