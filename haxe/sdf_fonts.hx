// Signed distance field text — sharp at any size
Float glyphSDF(vec2 uv, sampler2D sdf) {
    Float d = texture(sdf, uv).a;
    Float w = fwidth(d) * 0.5;
    return smoothstep(0.5 - w, 0.5 + w, d);  // <-- analytic anti-alias
}
