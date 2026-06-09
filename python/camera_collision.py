# Pull camera in when geometry blocks view
def resolve_camera_collision(vec3 from, vec3 to):  # -> vec3
    if RayHit h = raycast(from, normalize(to-from), len(to-from)):
        return h.pos + h.normal * skinWidth  # <-- shorten ray
        return to
