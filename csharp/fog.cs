// Exponential distance fog
Vector3 applyFog(Vector3 color, float dist, Vector3 fogColor) {
    float f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
