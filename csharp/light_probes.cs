// Interpolate stored indirect lighting at probe positions
Vector3 sampleProbes(Vector3 pos, ref ProbeGrid g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    Vector3 weights = trilinearWeights(pos, g);
    return blendProbeIrradiance(p, weights);  // <-- spatial GI lookup
}
