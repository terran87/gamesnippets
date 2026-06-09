// Cone-shaped point light
float spotAtten(vec3 L, vec3 spotDir, float inner, float outer) {
    float theta = dot(normalize(L), normalize(-spotDir));
    return clamp((theta - outer) / (inner - outer), 0, 1);  // <-- cone falloff
}
