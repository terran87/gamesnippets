#version 330 core

// Trace reflection ray in screen space
vec3 ssr(vec3 pos, vec3 R, sampler2D depth) {
    for (int s = 0; s < maxSteps; ++s) {
        vec3 p = pos + R * stepSize * s;
        vec2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) fragColor = vec4(texture(color, uv).rgb, 1.0);  // <-- hit
    }
    return fallbackEnv;
}
