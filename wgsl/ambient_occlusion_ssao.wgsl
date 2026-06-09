@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Darken creases using depth/normals
f32 ssao(vec2<f32> uv, vec3<f32> N, f32 depth) {
    f32 ao = 0;
    for (int i = 0; i < kernelSize; ++i) {
        vec3<f32> samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return 1.0 - ao / kernelSize;
}
