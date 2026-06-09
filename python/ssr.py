# Trace reflection ray in screen space
def ssr(vec3 pos, vec3 R, sampler2D depth):  # -> vec3
    for (int s = 0; s < maxSteps; ++s)
    vec3 p = pos + R * stepSize * s
    vec2 uv = project(p)
    if p.z < sampleDepth(depth, uv):  # <-- hit
        return texture(color, uv).rgb
return fallbackEnv
