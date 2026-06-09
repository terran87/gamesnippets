#version 330 core

// Pull camera in when geometry blocks view
vec3 resolveCameraCollision(vec3 from, vec3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        fragColor = vec4(h.pos + h.normal * skinWidth, 1.0);  // <-- shorten ray
    return to;
}
