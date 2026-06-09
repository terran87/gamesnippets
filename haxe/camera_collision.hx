// Pull camera in when geometry blocks view
vec3 resolveCameraCollision(vec3 from, vec3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return h.pos + h.normal * skinWidth;  // <-- shorten ray
    return to;
}
