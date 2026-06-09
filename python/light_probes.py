# Interpolate stored indirect lighting at probe positions
def sample_probes(vec3 pos, ProbeGrid& g):  # -> vec3
    Probe p[8]
    gatherNeighbors(g, pos, p)
    vec3 weights = trilinearWeights(pos, g)
    def blend_probe_irradiance(p, weights):  # -> return  # <-- spatial GI lookup
