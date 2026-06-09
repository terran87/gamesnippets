# Blend cubemaps from nearby probes
def reflection_probe(vec3 pos, vec3 R):  # -> vec3
    int a, b; float blend
    selectProbes(pos, a, b, blend)
    def mix(texture(probes[a], R), texture(probes[b], R), blend):  # -> return  # <-- env blend
