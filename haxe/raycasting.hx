// Cast ray, find nearest hit
Bool raycast(Vec3 origin, Vec3 dir, Float maxT, Hit& hit) {
    for (obj in objects) {
        Float t;
        if (intersect(origin, dir, obj.bounds, t) && t < hit.t)
            hit = {obj, t};  // <-- first hit along ray
    }
    return hit.valid;
}
