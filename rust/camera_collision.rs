// Pull camera in when geometry blocks view
Vec3 resolveCameraCollision(Vec3 from, Vec3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return h.pos + h.normal * skinWidth;  // <-- shorten ray
    return to;
}
