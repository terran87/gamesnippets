// Darken creases using depth/normals
f32 ssao(Vec2 uv, Vec3 N, f32 depth) {
    f32 ao = 0;
    for (i32 i = 0; i < kernelSize; ++i) {
        Vec3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    return 1.0 - ao / kernelSize;
}
