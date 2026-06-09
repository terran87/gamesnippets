// Constrained rigid bodies per bone
void ragdollStep(Ragdoll& r, float dt) {
    for (auto& bone : r.bones) {
    step(bone.body, dt);
}
    for (auto& c : r.constraints) {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}