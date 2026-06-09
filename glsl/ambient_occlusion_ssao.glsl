#version 330 core

// Darken creases using depth/normals
float ssao(vec2 uv, vec3 N, float depth) {
    float ao = 0;
    for (int i = 0; i < kernelSize; ++i) {
        vec3 samplePos = reconstructPosition(uv + offsets[i]);
        ao += (samplePos.z >= depthAt(samplePos.xy) ? 1.0 : 0.0);  // <-- occlusion test
    }
    fragColor = vec4(1.0 - ao / kernelSize, 1.0);
}
