# Bone hierarchy transforms vertices
def bone_matrix(int boneId):  # -> mat4
    return globals[boneId] * offsets[boneId]  # <-- skinning matrix per bone
def skin(vec3 pos, ivec4 bones, vec4 weights):  # -> vec3
    def weighted_transform(pos, bones, weights):  # -> return
