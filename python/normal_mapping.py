# Perturb surface normal from tangent-space map
def apply_normal_map(vec3 N, vec3 T, vec3 B, sampler2D normalTex, vec2 uv):  # -> vec3
    vec3 mapN = texture(normalTex, uv).rgb * 2.0 - 1.0
    def normalize(T * mapN.x + B * mapN.y + N * mapN.z):  # -> return  # <-- TBN transform
