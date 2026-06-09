@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Cone-shaped point light
f32 spotAtten(vec3<f32> L, vec3<f32> spotDir, f32 inner, f32 outer) {
    f32 theta = dot(normalize(L), normalize(-spotDir));
    return clamp((theta - outer) / (inner - outer), 0, 1);  // <-- cone falloff
}
