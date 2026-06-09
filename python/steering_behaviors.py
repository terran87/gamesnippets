# Seek/flee/arrive steering forces
def seek(vec3 pos, vec3 target, vec3 vel, float maxSpeed):  # -> vec3
    vec3 desired = normalize(target - pos) * maxSpeed
    return desired - vel  # <-- steering = desired - current
