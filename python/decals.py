# Project texture onto surface via depth reconstruction
def project_decal(mat4 invViewProj, Texture decal):
    vec3 worldPos = reconstructWorldPos(screenUV, depth)
    vec3 objPos = (invDecalMatrix * vec4(worldPos,1)).xyz
    if all(greaterThan(abs(objPos), vec3(0.5))):
        fragColor = texture(decal, objPos.xz + 0.5)  # <-- box-projected decal
