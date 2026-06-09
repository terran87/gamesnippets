@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Project texture onto surface via depth reconstruction
void projectDecal(mat4 invViewProj, Texture decal) {
    vec3<f32> worldPos = reconstructWorldPos(screenUV, depth);
    vec3<f32> objPos = (invDecalMatrix * vec4<f32>(worldPos,1)).xyz;
    if (all(greaterThan(abs(objPos), vec3<f32>(0.5)))) discard;
    fragColor = texture(decal, objPos.xz + 0.5);  // <-- box-projected decal
}
