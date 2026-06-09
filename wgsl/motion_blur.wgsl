@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Sample along velocity direction
vec3<f32> motionBlur(sampler2D tex, vec2<f32> uv, vec2<f32> velocity) {
    vec3<f32> sum = vec3<f32>(0);
    for (int i = 0; i < 8; ++i)
        sum += texture(tex, uv - velocity * i / 8.0).rgb;  // <-- velocity samples
    return sum / 8.0;
}
