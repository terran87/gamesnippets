# Multiple shadow maps for near/far splits
def cascaded_shadow(vec3 worldPos, float viewDepth):  # -> float
    int cascade = selectCascade(viewDepth, splitDistances)  # <-- pick CSM slice
    def sample_shadow(cascadeMaps[cascade], worldPos, cascadeMatrices[cascade]):  # -> return
