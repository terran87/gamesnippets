@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Render depth from light, compare in shader
f32 shadow(vec4<f32> lightClip, sampler2D shadowMap) {
    vec3<f32> proj = lightClip.xyz / lightClip.w * 0.5 + 0.5;
    f32 closest = texture(shadowMap, proj.xy).r;
    return proj.z - bias > closest ? 0.0 : 1.0;  // <-- depth compare
}
