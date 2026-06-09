// Cast ray, find nearest hit
bool raycast(Vec3 origin, Vec3 dir, float maxT, ref Hit hit) {
    foreach (var obj in objects) {
        float t;
        if (intersect(origin, dir, obj.bounds, t) && t < hit.t)
            hit = {obj, t};  // <-- first hit along ray
    }
    return hit.valid;
}
