// Exponential distance fog
Vec3 applyFog(Vec3 color, f32 dist, Vec3 fogColor) {
    f32 f = exp(-dist * fogDensity);  // <-- visibility falloff
    return mix(fogColor, color, f);
}
