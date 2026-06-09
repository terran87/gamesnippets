// Multiple shadow maps for near/far splits
Float cascadedShadow(vec3 worldPos, Float viewDepth) {
    Int cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    return sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]);
}
