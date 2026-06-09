# Cast ray, find nearest hit
def raycast(Vec3 origin, Vec3 dir, float maxT, Hit& hit):  # -> bool
    for obj in objects:
        float t
        if intersect(origin, dir, obj.bounds, t)  and  t < hit.t:
            hit =  # <-- first hit along ray
                obj, t
        return hit.valid
