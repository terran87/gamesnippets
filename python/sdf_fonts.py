# Signed distance field text — sharp at any size
def glyph_sdf(vec2 uv, sampler2D sdf):  # -> float
    float d = texture(sdf, uv).a
    float w = fwidth(d) * 0.5
    def smoothstep(0.5 - w, 0.5 + w, d):  # -> return  # <-- analytic anti-alias
