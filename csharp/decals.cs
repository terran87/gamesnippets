// Project texture onto surface via depth reconstruction
void projectDecal(Matrix4x4 invViewProj, Texture decal) {
    Vector3 worldPos = reconstructWorldPos(screenUV, depth);
    Vector3 objPos = (invDecalMatrix * Vector4(worldPos,1)).xyz;
    if (all(greaterThan(abs(objPos), Vector3(0.5)))) discard;
    fragColor = texture(decal, objPos.xz + 0.5);  // <-- box-projected decal
}
