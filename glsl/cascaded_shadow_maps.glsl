#version 330 core

// Multiple shadow maps for near/far splits
float cascadedShadow(vec3 worldPos, float viewDepth) {
    int cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    fragColor = vec4(sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]), 1.0);
}
