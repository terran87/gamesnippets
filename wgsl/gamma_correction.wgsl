@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Linear lighting -> sRGB output
vec3<f32> toSRGB(vec3<f32> linear) {
    return pow(linear, vec3<f32>(1.0/2.2));  // <-- correct display gamma
}
