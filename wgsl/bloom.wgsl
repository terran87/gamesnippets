@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Threshold bright pixels, blur, add back
vec3<f32> bloom(vec3<f32> color) {
    f32 bright = max(dot(color, vec3<f32>(0.2126,0.7152,0.0722)) - threshold, 0.0);
    vec3<f32> glow = blur(bright * color);  // <-- extract + blur highlights
    return color + glow;
}
