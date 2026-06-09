// Constrained rigid bodies per bone
fn ragdollStep(&mut Ragdoll r, f32 dt) {
    for bone in &mut r.bones {
    step(bone.body, dt);
}
    for c in &mut r.constraints {
        solveJoint(c);
}  // <-- hinge/ball joints between parts
}
