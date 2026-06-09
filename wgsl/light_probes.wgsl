@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Interpolate stored indirect lighting at probe positions
vec3<f32> sampleProbes(vec3<f32> pos, ProbeGrid& g) {
    Probe p[8];
    gatherNeighbors(g, pos, p);
    vec3<f32> weights = trilinearWeights(pos, g);
    return blendProbeIrradiance(p, weights);  // <-- spatial GI lookup
}
