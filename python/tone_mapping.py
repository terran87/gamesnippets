# Map HDR values to displayable range
def aces_film(vec3 x):  # -> vec3
    float a=2.51, b=0.03, c=2.43, d=0.59, e=0.14
    def clamp((x*(a*x+b))/(x*(c*x+d)+e), 0.0, 1.0):  # -> return  # <-- HDR to LDR
