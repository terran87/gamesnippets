cbuffer Constants : register(b0) { float4 params; };

// Raycast down to place foot on ground
void footIK(Bone& foot, float3 hint) {
    Ray down(foot.worldPos, float3(0,-1,0));
    if (Hit h = raycast(down))
        foot.worldPos.y = h.pos.y + footOffset;  // <-- ground conform
}
