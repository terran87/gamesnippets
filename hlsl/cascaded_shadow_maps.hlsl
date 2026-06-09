cbuffer Constants : register(b0) { float4 params; };

// Multiple shadow maps for near/far splits
float cascadedShadow(float3 worldPos, float viewDepth) {
    int cascade = selectCascade(viewDepth, splitDistances);  // <-- pick CSM slice
    return float4(sampleShadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]), 1.0);
}
