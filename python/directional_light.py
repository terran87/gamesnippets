# Parallel rays from infinite distance (sun)
class DirLight:
    def shade_dir(vec3 N, vec3 albedo, DirLight L):  # -> vec3
        float ndotl = max(dot(N, normalize(-L.direction)), 0.0)  # <-- sun term
        return albedo * L.color * ndotl
