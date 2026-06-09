# Threshold bright pixels, blur, add back
def bloom(vec3 color):  # -> vec3
    float bright = max(dot(color, vec3(0.2126,0.7152,0.0722)) - threshold, 0.0)
    vec3 glow = blur(bright * color)  # <-- extract + blur highlights
    return color + glow
