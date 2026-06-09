// Raycast down to place foot on ground
fn footIK(&mut Bone foot, Vec3 hint) {
    Ray down(foot.worldPos, Vec3(0,-1,0));
    if (Hit h = raycast(down))
        foot.worldPos.y = h.pos.y + footOffset;  // <-- ground conform
}
