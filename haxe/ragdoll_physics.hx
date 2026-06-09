// Constrained rigid bodies per bone
function ragdollStep(Ragdoll& r, Float dt) {
    for (bone in r.bones) {
    step(bone.body, dt);
}
    for (c in r.constraints) {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}
