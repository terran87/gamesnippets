// Fast approximate edge blur in screen space
Vector3 fxaa(sampler2D tex, Vector2 uv, Vector2 px) {
    float lumaN = luma(texture(tex, uv + Vector2(0, px.y)).rgb);
    float lumaE = luma(texture(tex, uv + Vector2(px.x, 0)).rgb);
    // ... compare neighbors, blend along edge direction  <-- screen-space AA
    return blended;
}
