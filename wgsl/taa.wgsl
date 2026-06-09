@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Reproject history buffer using motion vectors
vec3<f32> taa(vec3<f32> curr, vec2<f32> uv, vec2<f32> motion) {
    vec3<f32> history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return mix(history, curr, 0.1);  // clamp/validate to reduce ghosting
}
