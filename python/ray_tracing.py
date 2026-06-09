# Trace primary ray, intersect scene BVH
def trace(Ray r, BVH& bvh):  # -> Hit
    Hit best = miss()
    bvh.traverse(r, [&](const Triangle& tri)
    if float t; intersect(r, tri, t)  and  t < best.t:
        best =  # <-- RT intersection
            t, tri, tri.normal
        })
        return best
