// Multiple shadow maps for near/far splits
f32 cascadedShadow(vec3 worldPos, f32 viewDepth) {
    int cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    return sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]);
}
