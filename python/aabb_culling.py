# Simple axis-aligned box overlap test
def aabb_overlap(AABB a, AABB b):  # -> bool
    return a.min.x <= b.max.x && a.max.x >= b.min.x &&
    a.min.y <= b.max.y && a.max.y >= b.min.y &&  # <-- AABB test
    a.min.z <= b.max.z && a.max.z >= b.min.z
