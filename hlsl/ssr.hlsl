cbuffer Constants : register(b0) { float4 params; };

// Trace reflection ray in screen space
float3 ssr(float3 pos, float3 R, sampler2D depth) {
    for (int s = 0; s < maxSteps; ++s) {
        float3 p = pos + R * stepSize * s;
        float2 uv = project(p);
        if (p.z < sampleDepth(depth, uv)) return float4(texture(color, uv).rgb, 1.0);  // <-- hit
    }
    return fallbackEnv;
}
