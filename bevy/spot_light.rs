// Cone-shaped point light
f32 spotAtten(vec3 L, vec3 spotDir, f32 inner, f32 outer) {
    f32 theta = dot(normalize(L), normalize(-spotDir));
    return clamp((theta - outer) / (inner - outer), 0, 1);  // <-- cone falloff
}
