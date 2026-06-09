// Render depth from light, compare in shader
float shadow(Vector4 lightClip, sampler2D shadowMap) {
    Vector3 proj = lightClip.xyz / lightClip.w * 0.5 + 0.5;
    float closest = texture(shadowMap, proj.xy).r;
    return proj.z - bias > closest ? 0.0 : 1.0;  // <-- depth compare
}
