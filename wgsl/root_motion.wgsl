@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Animation displacement drives character position
void applyRootMotion(Character& c, Pose& p) {
    vec3<f32> delta = p.rootDelta;  // extracted from hip bone animation
    c.position += c.rotation * delta;  // <-- anim moves body
}
