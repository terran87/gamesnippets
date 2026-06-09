#version 330 core

// Raycast down to place foot on ground
void footIK(Bone& foot, vec3 hint) {
    Ray down(foot.worldPos, vec3(0,-1,0));
    if (Hit h = raycast(down))
        foot.worldPos.y = h.pos.y + footOffset;  // <-- ground conform
}
