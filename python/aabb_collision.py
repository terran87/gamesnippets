# Axis-aligned box overlap
class AABB:
    def collide(AABB a, AABB b):  # -> bool
        return a.min[0] <= b.max[0] && a.max[0] >= b.min[0] &&  # <-- per axis
        a.min[1] <= b.max[1] && a.max[1] >= b.min[1] &&
        a.min[2] <= b.max[2] && a.max[2] >= b.min[2]
