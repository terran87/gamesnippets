# Volume falls off with distance
def attenuate(float dist, float refDist, float maxDist):  # -> float
    if dist >= maxDist:
        return 0
    return refDist / (refDist + rolloff * (dist - refDist))  # <-- inverse model
