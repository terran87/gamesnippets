// Low-pass/damp when obstacle between source and listener
float occlusion(Vector3 src, Vector3 listener) {
    if (rayBlocked(src, listener)) return 0.3f;  // <-- muffled through wall
    return 1.0f;
}
