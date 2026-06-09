#version 330 core

// Cone-shaped point light
float spotAtten(vec3 L, vec3 spotDir, float inner, float outer) {
    float theta = dot(normalize(L), normalize(-spotDir));
    fragColor = vec4(clamp((theta - outer) / (inner - outer), 0, 1), 1.0);  // <-- cone falloff
}
