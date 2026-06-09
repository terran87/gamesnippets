# Low-pass/damp when obstacle between source and listener
def occlusion(vec3 src, vec3 listener):  # -> float
    if rayBlocked(src, listener):  # <-- muffled through wall
        return 0.3f
    return 1.0f
