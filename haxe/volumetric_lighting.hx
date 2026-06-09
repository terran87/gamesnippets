// Ray march through shadow map for god rays
Float volumetric(vec3 origin, vec3 dir, Float maxDist) {
    Float accum = 0, transmittance = 1;
    for (Float t = 0; t < maxDist; t += step) {
        Float shadow = sampleShadow(origin + dir * t);
        accum += transmittance * (1 - shadow) * step;  // <-- in-scattering
        transmittance *= exp(-density * step);
    }
    return accum;
}
