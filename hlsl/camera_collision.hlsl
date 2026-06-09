cbuffer Constants : register(b0) { float4 params; };

// Pull camera in when geometry blocks view
float3 resolveCameraCollision(float3 from, float3 to) {
    if (RayHit h = raycast(from, normalize(to-from), len(to-from)))
        return float4(h.pos + h.normal * skinWidth, 1.0);  // <-- shorten ray
    return to;
}
