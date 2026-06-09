# Exponential distance fog
def apply_fog(vec3 color, float dist, vec3 fogColor):  # -> vec3
    float f = exp(-dist * fogDensity)  # <-- visibility falloff
    def mix(fogColor, color, f):  # -> return
