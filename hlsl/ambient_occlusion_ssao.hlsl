cbuffer Constants : register(b0) { float4 params; };

// Darken creases using depth/normals
float ssao(float2 uv, float3 N, float depth) {
    float ao = 0;
    for (int i = 0; i < kernelSize; ++i) {
        float3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return float4(1.0 - ao / kernelSize, 1.0);
}
