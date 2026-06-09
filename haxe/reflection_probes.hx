// Blend cubemaps from nearby probes
vec3 reflectionProbe(vec3 pos, vec3 R) {
    Int a, b; Float blend;
    selectProbes(pos, a, b, blend);
    return mix(texture(probes[a], R), texture(probes[b], R), blend);  // <-- env blend
}
