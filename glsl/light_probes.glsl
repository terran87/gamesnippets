#version 330 core

// Interpolate stored indirect lighting at probe positions
vec3 sampleProbes(vec3 pos, ProbeGrid& g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    vec3 weights = trilinearWeights(pos, g);
    fragColor = vec4(blendProbeIrradiance(p, weights), 1.0);  // <-- spatial GI lookup
}
