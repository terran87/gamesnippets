// Constrained rigid bodies per bone
void ragdollStep(ref Ragdoll r, float dt) {
    foreach (var bone in r.bones) {
    step(bone.body, dt);
}
    foreach (var c in r.constraints) {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}
