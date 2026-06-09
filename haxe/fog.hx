// Exponential distance fog
vec3 applyFog(vec3 color, Float dist, vec3 fogColor) {
    Float f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
