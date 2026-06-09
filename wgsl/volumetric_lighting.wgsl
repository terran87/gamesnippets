@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Ray march through shadow map for god rays
f32 volumetric(vec3<f32> origin, vec3<f32> dir, f32 maxDist) {
    f32 accum = 0, transmittance = 1;
    for (f32 t = 0; t < maxDist; t += step) {
        f32 shadow = sampleShadow(origin + dir * t);
        accum += transmittance * (1 - shadow) * step;  // <-- in-scattering
        transmittance *= exp(-density * step);
    }
    return accum;
}
