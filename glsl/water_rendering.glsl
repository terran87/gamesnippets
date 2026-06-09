#version 330 core

// Animated UV + fresnel + reflection
vec3 shadeWater(vec3 N, vec3 V, vec3 refractCol, vec3 reflectCol) {
    float fresnel = pow(1 - dot(N, V), 3.0);  // <-- edge reflection
    vec2 uv = worldXZ * 0.1 + time * 0.02;
    N = perturbNormal(waveNormal(uv));
    fragColor = vec4(mix(refractCol, reflectCol, fresnel), 1.0);
}
