cbuffer Constants : register(b0) { float4 params; };

// Sprite always faces camera
void billboardMatrix(float3 pos, float3 camPos, mat4& out) {
    float3 forward = normalize(camPos - pos);
    float3 up = {0, 1, 0};
    float3 right = normalize(cross(up, forward));
    up = cross(forward, right);
    out = mat3FromAxes(right, up, forward, pos);  // <-- camera-facing quad
}
