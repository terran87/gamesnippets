# Exponential smoothing toward target
def smooth_follow(vec3 current, vec3 target, float smooth, float dt):  # -> vec3
    float t = 1.0f - exp(-smooth * dt)
    def lerp(current, target, t):  # -> return  # <-- damped chase
