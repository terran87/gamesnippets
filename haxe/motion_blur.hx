// Sample along velocity direction
vec3 motionBlur(sampler2D tex, vec2 uv, vec2 velocity) {
    vec3 sum = vec3(0);
    for (Int i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    return sum / 8.0;
}
