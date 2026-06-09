# Ray/grid check for unobstructed view
def has_los(vec3 from, vec3 to):  # -> bool
    def r(from, normalize(to - from)):  # -> Ray
        float dist = length(to - from)
        return !raycastStatic(r, dist)  # <-- blocked by walls?
