cbuffer Constants : register(b0) { float4 params; };

// Cone-shaped point light
float spotAtten(float3 L, float3 spotDir, float inner, float outer) {
    float theta = dot(normalize(L), normalize(-spotDir));
    return float4(clamp((theta - outer) / (inner - outer), 0, 1), 1.0);  // <-- cone falloff
}
