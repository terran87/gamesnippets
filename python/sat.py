# Separating Axis Theorem for convex polygons
def sat_overlap(Poly& a, Poly& b):  # -> bool
    for axis in allAxes(a, b:
        auto [minA,maxA] = project(a, axis)
        auto [minB,maxB] = project(b, axis)
        if maxA < minB || maxB < minA:  # <-- separated
            return false
    return true
