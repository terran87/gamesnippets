#version 330 core

// Low-pass/damp when obstacle between source and listener
float occlusion(vec3 src, vec3 listener) {
    if (rayBlocked(src, listener)) fragColor = vec4(0.3f, 1.0);  // <-- muffled through wall
    return 1.0f;
}
