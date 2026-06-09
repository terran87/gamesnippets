# Test ray or shape against triangle soup (often BVH accelerated)
def hit_mesh(Ray r, MeshCollider& m, Hit& out):  # -> bool
    return m.bvh.traverse(r, [&](Tri& t)
    def intersect_ray_triangle(r, t, out):  # -> return  # <-- per-triangle test
        })
