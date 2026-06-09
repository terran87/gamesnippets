// Trace reflection ray in screen space
vec3 ssr(vec3 pos, vec3 R, sampler2D depth) {
    for (Int s = 0; s < maxSteps; ++s) {
        vec3 p = pos + R * stepSize * s;
        vec2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return texture(color, uv).rgb;  // <-- hit
    }
    return fallbackEnv;
}
