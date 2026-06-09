@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Fast approximate edge blur in screen space
vec3<f32> fxaa(sampler2D tex, vec2<f32> uv, vec2<f32> px) {
    f32 lumaN = luma(texture(tex, uv + vec2<f32>(0, px.y)).rgb);
    f32 lumaE = luma(texture(tex, uv + vec2<f32>(px.x, 0)).rgb);
    // ... compare neighbors, blend along edge direction  <-- screen-space AA
    return blended;
}
