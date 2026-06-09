# Oriented boxes via separating axes
def obb_overlap(OBB a, OBB b):  # -> bool
    vec3 axes[15]
    gatherAxes(a, b, axes)
    for axis in axes:
        if !overlapOnAxis(a, b, axis):  # <-- SAT for OBB
            return false
        return true
