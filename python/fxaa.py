# Fast approximate edge blur in screen space
def fxaa(sampler2D tex, vec2 uv, vec2 px):  # -> vec3
    float lumaN = luma(texture(tex, uv + vec2(0, px.y)).rgb)
    float lumaE = luma(texture(tex, uv + vec2(px.x, 0)).rgb)
    return blended
