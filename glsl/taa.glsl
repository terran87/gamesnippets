#version 330 core

// Reproject history buffer using motion vectors
vec3 taa(vec3 curr, vec2 uv, vec2 motion) {
    vec3 history = texture(historyTex, uv - motion).rgb;  // <-- temporal blend
    fragColor = vec4(mix(history, curr, 0.1), 1.0);  // clamp/validate to reduce ghosting
}
