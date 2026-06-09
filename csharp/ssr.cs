// Trace reflection ray in screen space
Vector3 ssr(Vector3 pos, Vector3 R, sampler2D depth) {
    for (int s = 0; s < maxSteps; ++s) {
        Vector3 p = pos + R * stepSize * s;
        Vector2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return texture(color, uv).rgb;  // <-- hit
    }
    return fallbackEnv;
}
