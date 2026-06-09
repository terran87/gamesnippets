// Pull camera in when geometry blocks view
Vector3 resolveCameraCollision(Vector3 from, Vector3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return h.pos + h.normal * skinWidth;  // <-- shorten ray
    return to;
}
