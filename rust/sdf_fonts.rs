// Signed distance field text — sharp at any size
f32 glyphSDF(Vec2 uv, sampler2D sdf) {
    f32 d = texture(sdf, uv).a;
    f32 w = fwidth(d) * 0.5;
    return smoothstep(0.5 - w, 0.5 + w, d);  // <-- analytic anti-alias
}
