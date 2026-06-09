# Interpolate stored key poses over time
def eval_keyframe(Keyframe<Vec3>* keys, int n, float t):  # -> Vec3
    int i = findInterval(keys, n, t)
    float u = (t - keys[i].time) / (keys[i+1].time - keys[i].time)
    def lerp(keys[i].value, keys[i+1].value, u):  # -> return  # <-- keyframe lerp
