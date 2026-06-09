// Parameter-driven animation graph
Pose evalBlendTree(BlendNode* root, Float speed, Float turn) {
    Pose walk = sampleClip("walk", speed);
    Pose run  = sampleClip("run", speed);
    return blend(walk, run, saturate((speed - 2) / 3));  // <-- tree evaluation
}
