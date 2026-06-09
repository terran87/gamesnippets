// Parameter-driven animation graph
Pose evalBlendTree(BlendNode* root, float speed, float turn) {
    Pose walk = sampleClip("walk", speed);
    Pose run  = sampleClip("run", speed);
    return blend(walk, run, saturate((speed - 2) / 3));  // <-- tree evaluation
}
