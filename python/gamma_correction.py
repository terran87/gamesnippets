# Linear lighting -> sRGB output
def to_srgb(vec3 linear):  # -> vec3
    def pow(linear, vec3(1.0/2.2)):  # -> return  # <-- correct display gamma
