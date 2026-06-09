# Möller–Trumbore ray-triangle test
def ray_tri(vec3 O, vec3 D, vec3 v0, vec3 v1, vec3 v2, float& t):  # -> bool
    vec3 e1 = v1-v0, e2 = v2-v0
    vec3 p = cross(D, e2)
    float det = dot(e1, p)
    if fabs(det) < 1e-6f:
        return false
    t = dot(v0-O, p) / det  # <-- hit distance
    return t > 0
