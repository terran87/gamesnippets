cbuffer Constants : register(b0) { float4 params; };

// Project texture onto surface via depth reconstruction
void projectDecal(mat4 invViewProj, Texture decal) {
    float3 worldPos = reconstructWorldPos(screenUV, depth);
    float3 objPos = (invDecalMatrix * float4(worldPos,1)).xyz;
    if (all(greaterThan(abs(objPos), float3(0.5)))) discard;
    fragColor = texture(decal, objPos.xz + 0.5);  // <-- box-projected decal
}
