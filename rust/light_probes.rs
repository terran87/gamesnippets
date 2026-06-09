// Interpolate stored indirect lighting at probe positions
Vec3 sampleProbes(Vec3 pos, &mut ProbeGrid g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    Vec3 weights = trilinearWeights(pos, g);
    return blendProbeIrradiance(p, weights);  // <-- spatial GI lookup
}
