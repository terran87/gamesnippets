# Cubic Bezier point on curve
def bezier(vec3 p0, vec3 p1, vec3 p2, vec3 p3, float t):  # -> vec3
    float u = 1 - t
    return u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3  # <-- curve eval
