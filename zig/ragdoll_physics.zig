// Constrained rigid bodies per bone
fn ragdollStep(Ragdoll& r, f32 dt) {
    for (r.bones) |*const| bone {
    step(bone.body, dt);
}
    for (r.constraints) |*const| c {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}
