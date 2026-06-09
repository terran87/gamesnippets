# Flat shading: one normal per face
def face_normal(vec3 a, vec3 b, vec3 c):  # -> vec3
    def normalize(cross(b - a, c - a)):  # -> return  # <-- per-triangle normal
