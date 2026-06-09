// Darken creases using depth/normals
float ssao(Vector2 uv, Vector3 N, float depth) {
    float ao = 0;
    for (int i = 0; i < kernelSize; ++i) {
        Vector3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return 1.0 - ao / kernelSize;
}
