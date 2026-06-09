// Cast ray, find nearest hit
bool raycast(Vec3 origin, Vec3 dir, f32 maxT, Hit& hit) {
    for (objects) |*const| obj {
        f32 t;
        if (intersect(origin, dir, obj.bounds, t) && t < hit.t)
            hit = {obj, t};  // <-- first hit along ray
    }
    return hit.valid;
}
