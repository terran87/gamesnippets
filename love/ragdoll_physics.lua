-- Constrained rigid bodies per bone
function ragdollStep(Ragdoll& r, float dt) 
    for _, bone in ipairs(r.bones) 
    step(bone.body, dt);

    for _, c in ipairs(r.constraints) 
        solveJoint(c);
  -- <-- hinge/ball joints between parts
