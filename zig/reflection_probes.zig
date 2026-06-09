// Blend cubemaps from nearby probes
Vec3 reflectionProbe(Vec3 pos, Vec3 R) {
    i32 a, b; f32 blend;
    selectProbes(pos, a, b, blend);
    return mix(texture(probes[a], R), texture(probes[b], R), blend);  // <-- env blend
}
