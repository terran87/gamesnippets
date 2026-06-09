#version 330 core

// Exponential distance fog
vec3 applyFog(vec3 color, float dist, vec3 fogColor) {
    float f = exp(-dist * fogDensity);  // <-- visibility falloff
    fragColor = vec4(mix(fogColor, color, f), 1.0);
}
