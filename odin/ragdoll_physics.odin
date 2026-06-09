// Constrained rigid bodies per bone
ragdollStep :: proc(Ragdoll& r, f32 dt) {
    for &bone in r.bones {
    step(bone.body, dt);
}
    for &c in r.constraints {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}
