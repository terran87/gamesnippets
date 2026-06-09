@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Raycast down to place foot on ground
void footIK(Bone& foot, vec3<f32> hint) {
    Ray down(foot.worldPos, vec3<f32>(0,-1,0));
    if (Hit h = raycast(down))
        foot.worldPos.y = h.pos.y + footOffset;  // <-- ground conform
}
