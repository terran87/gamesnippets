#version 330 core

// Sample along velocity direction
vec3 motionBlur(sampler2D tex, vec2 uv, vec2 velocity) {
    vec3 sum = vec3(0);
    for (int i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    fragColor = vec4(sum / 8.0, 1.0);
}
