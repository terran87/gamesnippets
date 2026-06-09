#version 330 core

// Render depth from light, compare in shader
float shadow(vec4 lightClip, sampler2D shadowMap) {
    vec3 proj = lightClip.xyz / lightClip.w * 0.5 + 0.5;
    float closest = texture(shadowMap, proj.xy).r;
    fragColor = vec4(proj.z - bias > closest ? 0.0 : 1.0, 1.0);  // <-- depth compare
}
