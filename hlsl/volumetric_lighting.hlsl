cbuffer Constants : register(b0) { float4 params; };

// Ray march through shadow map for god rays
float volumetric(float3 origin, float3 dir, float maxDist) {
    float accum = 0, transmittance = 1;
    for (float t = 0; t < maxDist; t += step) {
        float shadow = sampleShadow(origin + dir * t);
        accum += transmittance * (1 - shadow) * step;  // <-- in-scattering
        transmittance *= exp(-density * step);
    }
    return float4(accum, 1.0);
}
