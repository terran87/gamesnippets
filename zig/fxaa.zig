// Fast approximate edge blur in screen space
Vec3 fxaa(sampler2D tex, Vec2 uv, Vec2 px) {
    f32 lumaN = luma(texture(tex, uv + Vec2(0, px.y)).rgb);
    f32 lumaE = luma(texture(tex, uv + Vec2(px.x, 0)).rgb);
    // ... compare neighbors, blend along edge direction  <-- screen-space AA
    return blended;
}
