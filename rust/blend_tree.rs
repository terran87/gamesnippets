// Parameter-driven animation graph
Pose evalBlendTree(&mut BlendNode root, f32 speed, f32 turn) {
    Pose walk = sampleClip("walk", speed);
    Pose run  = sampleClip("run", speed);
    return blend(walk, run, saturate((speed - 2) / 3));  // <-- tree evaluation
}
