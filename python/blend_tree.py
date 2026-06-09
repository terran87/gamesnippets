# Parameter-driven animation graph
def eval_blend_tree(BlendNode* root, float speed, float turn):  # -> Pose
    Pose walk = sampleClip("walk", speed)
    Pose run  = sampleClip("run", speed)
    def blend(walk, run, saturate((speed - 2) / 3)):  # -> return  # <-- tree evaluation
