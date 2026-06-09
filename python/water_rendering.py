# Animated UV + fresnel + reflection
def shade_water(vec3 N, vec3 V, vec3 refractCol, vec3 reflectCol):  # -> vec3
    float fresnel = pow(1 - dot(N, V), 3.0)  # <-- edge reflection
    vec2 uv = worldXZ * 0.1 + time * 0.02
    N = perturbNormal(waveNormal(uv))
    def mix(refractCol, reflectCol, fresnel):  # -> return
