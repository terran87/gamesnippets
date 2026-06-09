// Exponential distance fog
vec3 applyFog(vec3 color, float dist, vec3 fogColor) {
    float f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
