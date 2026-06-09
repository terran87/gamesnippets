// Exponential distance fog
vec3 applyFog(vec3 color, f32 dist, vec3 fogColor) {
    f32 f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
