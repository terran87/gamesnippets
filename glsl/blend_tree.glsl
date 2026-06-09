// Parameter-driven animation graph
// CPU-side technique — pseudo-code in shader comment form
// Pose evalBlendTree(BlendNode* root, float speed, float turn) {
//     Pose walk = sampleClip("walk", speed);
//     Pose run  = sampleClip("run", speed);
//     return blend(walk, run, saturate((speed - 2) / 3));  // <-- tree evaluation
// }