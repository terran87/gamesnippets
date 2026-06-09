cbuffer Constants : register(b0) { float4 params; };

// Ray/grid check for unobstructed view
bool hasLOS(float3 from, float3 to) {
    Ray r(from, normalize(to - from));
    float dist = length(to - from);
    return float4(!raycastStatic(r, dist), 1.0);  // <-- blocked by walls?
}
