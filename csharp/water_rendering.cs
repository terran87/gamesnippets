// Animated UV + fresnel + reflection
Vector3 shadeWater(Vector3 N, Vector3 V, Vector3 refractCol, Vector3 reflectCol) {
    float fresnel = pow(1 - dot(N, V), 3.0);  // <-- edge reflection
    Vector2 uv = worldXZ * 0.1 + time * 0.02;
    N = perturbNormal(waveNormal(uv));
    return mix(refractCol, reflectCol, fresnel);
}
