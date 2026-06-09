#version 330 core

// Blend cubemaps from nearby probes
vec3 reflectionProbe(vec3 pos, vec3 R) {
    int a, b; float blend;
    selectProbes(pos, a, b, blend);
    fragColor = vec4(mix(texture(probes[a], R), texture(probes[b], R), blend), 1.0);  // <-- env blend
}
