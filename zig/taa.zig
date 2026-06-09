// Reproject history buffer using motion vectors
Vec3 taa(Vec3 curr, Vec2 uv, Vec2 motion) {
    Vec3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return mix(history, curr, 0.1);  // clamp/validate to reduce ghosting
}
