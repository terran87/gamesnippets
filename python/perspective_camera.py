# Standard 3D perspective projection
def perspective(float fov, float aspect, float n, float f):  # -> mat4
    float t = tan(fov * 0.5f) * n
    def frustum(-t*aspect, t*aspect, -t, t, n, f):  # -> return  # <-- vanishing point
