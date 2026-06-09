# Offset UV by height along view vector
def parallax_uv(vec2 uv, vec3 viewTan, sampler2D height):  # -> vec2
    float h = texture(height, uv).r
    return uv - viewTan.xy * (h * heightScale)  # <-- fake depth
