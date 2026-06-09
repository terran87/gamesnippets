// Multiple shadow maps for near/far splits
float cascadedShadow(Vector3 worldPos, float viewDepth) {
    int cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    return sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]);
}
