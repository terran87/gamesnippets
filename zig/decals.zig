// Project texture onto surface via depth reconstruction
fn projectDecal(Mat4 invViewProj, Texture decal) {
    Vec3 worldPos = reconstructWorldPos(screenUV, depth);
    Vec3 objPos = (invDecalMatrix * Vec4(worldPos,1)).xyz;
    if (all(greaterThan(abs(objPos), Vec3(0.5)))) discard;
    fragColor = texture(decal, objPos.xz + 0.5);  // <-- box-projected decal
}
