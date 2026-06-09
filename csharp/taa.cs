// Reproject history buffer using motion vectors
Vector3 taa(Vector3 curr, Vector2 uv, Vector2 motion) {
    Vector3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return mix(history, curr, 0.1);  // clamp/validate to reduce ghosting
}
