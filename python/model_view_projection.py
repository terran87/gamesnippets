# Object -> world -> view -> clip
def mvp(mat4 model, mat4 view, mat4 proj):  # -> mat4
    return proj * view * model  # <-- standard transform chain
vec4 clip = mvp * vec4(localPos, 1)
