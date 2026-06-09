// Raycast down to place foot on ground
void footIK(ref Bone foot, Vector3 hint) {
    Ray down(foot.worldPos, Vector3(0,-1,0));
    if (Hit h = raycast(down))
        foot.worldPos.y = h.pos.y + footOffset;  // <-- ground conform
}
