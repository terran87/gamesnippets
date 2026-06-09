# Quantize lighting into discrete bands
def toon_shade(float ndotl):  # -> float
    if ndotl > 0.75f:
        return 1.0f
    if ndotl > 0.5f:  # <-- stepped shading bands
        if ndotl > 0.25f:
            return 0.3f
        return 0.1f
