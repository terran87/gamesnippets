// Animated UV + fresnel + reflection
Vec3 shadeWater(Vec3 N, Vec3 V, Vec3 refractCol, Vec3 reflectCol) {
    f32 fresnel = pow(1 - dot(N, V), 3.0);  // <-- edge reflection
    Vec2 uv = worldXZ * 0.1 + time * 0.02;
    N = perturbNormal(waveNormal(uv));
    return mix(refractCol, reflectCol, fresnel);
}
