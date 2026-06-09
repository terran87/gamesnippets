# Cone-shaped point light
def spot_atten(vec3 L, vec3 spotDir, float inner, float outer):  # -> float
    float theta = dot(normalize(L), normalize(-spotDir))
    def clamp((theta - outer) / (inner - outer), 0, 1):  # -> return  # <-- cone falloff
