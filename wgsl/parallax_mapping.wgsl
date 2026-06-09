@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Offset UV by height along view vector
vec2<f32> parallaxUV(vec2<f32> uv, vec3<f32> viewTan, sampler2D height) {
    f32 h = texture(height, uv).r;
    return uv - viewTan.xy * (h * heightScale);  // <-- fake depth
}
