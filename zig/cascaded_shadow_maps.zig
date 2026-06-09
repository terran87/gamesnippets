// Multiple shadow maps for near/far splits
f32 cascadedShadow(Vec3 worldPos, f32 viewDepth) {
    i32 cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    return sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]);
}
