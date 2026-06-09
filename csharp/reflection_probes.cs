// Blend cubemaps from nearby probes
Vector3 reflectionProbe(Vector3 pos, Vector3 R) {
    int a, b; float blend;
    selectProbes(pos, a, b, blend);
    return mix(texture(probes[a], R), texture(probes[b], R), blend);  // <-- env blend
}
