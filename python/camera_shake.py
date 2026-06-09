# Add Perlin/noise offset on hit/explosion
def camera_shake(float time, float intensity):  # -> vec3
    return
        (noise(time*20)-0.5f)*intensity,
    (noise(time*25)-0.5f)*intensity, 0 }  # <-- procedural shake
