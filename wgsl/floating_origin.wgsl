@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Rebasing world when player moves far from origin
void rebasing(Player& p, std::vector<Entity>& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3<f32> offset = p.pos;
        p.pos = {0,0,0};
        for (auto& e : all) e.pos -= offset;  // <-- precision fix
    }
}
