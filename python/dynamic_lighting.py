# Lights evaluated each frame in real time
def update_lights(Scene& s, float dt):
    for L in s.lights:
        L.intensity = computeAtRuntime(L, s)  # <-- no prebake
        shadeAll(s)
