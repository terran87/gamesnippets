// Sample along velocity direction
Vec3 motionBlur(sampler2D tex, Vec2 uv, Vec2 velocity) {
    Vec3 sum = Vec3(0);
    for (i32 i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    return sum / 8.0;
}
