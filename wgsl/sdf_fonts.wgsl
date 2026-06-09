@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Signed distance field text — sharp at any size
f32 glyphSDF(vec2<f32> uv, sampler2D sdf) {
    f32 d = texture(sdf, uv).a;
    f32 w = fwidth(d) * 0.5;
    return smoothstep(0.5 - w, 0.5 + w, d);  // <-- analytic anti-alias
}
