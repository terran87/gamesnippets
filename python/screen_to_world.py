# Unproject screen coords to world ray/point
def screen_to_world(float sx, float sy, float depth, mat4 invVP):  # -> vec3
    vec4 ndc =
        sx*2-1, 1-sy*2, depth*2-1, 1
    vec4 w = invVP * ndc
    return w.xyz / w.w  # <-- inverse projection
