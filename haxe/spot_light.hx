// Cone-shaped point light
Float spotAtten(vec3 L, vec3 spotDir, Float inner, Float outer) {
    Float theta = dot(normalize(L), normalize(-spotDir));
    return clamp((theta - outer) / (inner - outer), 0, 1);  // <-- cone falloff
}
