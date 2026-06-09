// Reproject history buffer using motion vectors
vec3 taa(vec3 curr, vec2 uv, vec2 motion) {
    vec3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    return mix(history, curr, 0.1);  // clamp/validate to reduce ghosting
}
