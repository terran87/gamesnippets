@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Ray/grid check for unobstructed view
bool hasLOS(vec3<f32> from, vec3<f32> to) {
    Ray r(from, normalize(to - from));
    f32 dist = length(to - from);
    return !raycastStatic(r, dist);  // <-- blocked by walls?
}
