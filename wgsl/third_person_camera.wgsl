@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Camera behind and above target
void updateThirdPerson(Camera& c, Entity& target) {
    vec3<f32> offset = target.rot * vec3<f32>(0, 2, -5);
    c.pos = target.pos + offset;
    c.view = lookAt(c.pos, target.pos + vec3<f32>(0,1,0), up);  // <-- orbit offset
}
