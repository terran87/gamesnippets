// Darken creases using depth/normals
f32 ssao(vec2 uv, vec3 N, f32 depth) {
    f32 ao = 0;
    for (int i = 0; i < kernelSize; ++i) {
        vec3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return 1.0 - ao / kernelSize;
}
