@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Low-pass/damp when obstacle between source and listener
f32 occlusion(vec3<f32> src, vec3<f32> listener) {
    if (rayBlocked(src, listener)) return 0.3f;  // <-- muffled through wall
    return 1.0f;
}
