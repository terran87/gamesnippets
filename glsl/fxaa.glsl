#version 330 core

// Fast approximate edge blur in screen space
vec3 fxaa(sampler2D tex, vec2 uv, vec2 px) {
    float lumaN = luma(texture(tex, uv + vec2(0, px.y)).rgb);
    float lumaE = luma(texture(tex, uv + vec2(px.x, 0)).rgb);
    // ... compare neighbors, blend along edge direction  <-- screen-space AA
    fragColor = vec4(blended, 1.0);
}
