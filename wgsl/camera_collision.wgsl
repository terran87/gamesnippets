@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Pull camera in when geometry blocks view
vec3<f32> resolveCameraCollision(vec3<f32> from, vec3<f32> to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return h.pos + h.normal * skinWidth;  // <-- shorten ray
    return to;
}
