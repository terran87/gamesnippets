// Render depth from light, compare in shader
f32 shadow(vec4 lightClip, sampler2D shadowMap) {
    vec3 proj = lightClip.xyz / lightClip.w * 0.5 + 0.5;
    f32 closest = texture(shadowMap, proj.xy).r;
    return proj.z - bias > closest ? 0.0 : 1.0;  // <-- depth compare
}
