// Sample along velocity direction
Vector3 motionBlur(sampler2D tex, Vector2 uv, Vector2 velocity) {
    Vector3 sum = Vector3(0);
    for (int i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    return sum / 8.0;
}
