# Linear vs spherical interpolation
def lerp(vec3 a, vec3 b, float t):  # -> vec3
    def slerp(Quat a, Quat b, float t):  # -> Quat
        float d = dot(a, b)
        return sin((1-t)*theta)/sin(theta)*a + sin(t*theta)/sin(theta)*b  # <-- rot blend
