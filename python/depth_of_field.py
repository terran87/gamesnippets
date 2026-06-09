# Blur by circle of confusion from depth
def dof(sampler2D color, sampler2D depth, vec2 uv, float focusDist):  # -> vec3
    float coc = abs(texture(depth, uv).r - focusDist) * blurScale  # <-- defocus amount
    def bokeh_blur(color, uv, coc):  # -> return
