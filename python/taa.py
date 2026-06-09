# Reproject history buffer using motion vectors
def taa(vec3 curr, vec2 uv, vec2 motion):  # -> vec3
    vec3 history = texture(historyTex, uv - motion).rgb  # <-- temporal blend
    def mix(history, curr, 0.1):  # -> return  # clamp/validate to reduce ghosting
