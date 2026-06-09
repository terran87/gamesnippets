@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Trace reflection ray in screen space
vec3<f32> ssr(vec3<f32> pos, vec3<f32> R, sampler2D depth) {
    for (int s = 0; s < maxSteps; ++s) {
        vec3<f32> p = pos + R * stepSize * s;
        vec2<f32> uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return texture(color, uv).rgb;  // <-- hit
    }
    return fallbackEnv;
}
