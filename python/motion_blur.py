# Sample along velocity direction
def motion_blur(sampler2D tex, vec2 uv, vec2 velocity):  # -> vec3
    vec3 sum = vec3(0)
    for (int i = 0; i < 8; ++i)
    sum += texture(tex, uv - velocity * i / 8.0).rgb  # <-- velocity samples
    return sum / 8.0
