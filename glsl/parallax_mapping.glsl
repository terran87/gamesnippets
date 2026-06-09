#version 330 core

// Offset UV by height along view vector
vec2 parallaxUV(vec2 uv, vec3 viewTan, sampler2D height) {
    float h = texture(height, uv).r;
    fragColor = vec4(uv - viewTan.xy * (h * heightScale), 1.0);  // <-- fake depth
}
