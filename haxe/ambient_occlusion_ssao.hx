// Darken creases using depth/normals
Float ssao(vec2 uv, vec3 N, Float depth) {
    Float ao = 0;
    for (Int i = 0; i < kernelSize; ++i) {
        vec3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return 1.0 - ao / kernelSize;
}
