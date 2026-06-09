// Trace reflection ray in screen space
Vec3 ssr(Vec3 pos, Vec3 R, sampler2D depth) {
    for (i32 s = 0; s < maxSteps; ++s) {
        Vec3 p = pos + R * stepSize * s;
        Vec2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return texture(color, uv).rgb;  // <-- hit
    }
    return fallbackEnv;
}
