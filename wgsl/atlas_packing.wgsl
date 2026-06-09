@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack(std::vector<Texture>& texs) {
    ShelfPacker p(atlasSize);
    for (auto& t : texs) p.insert(t);  // <-- bin packing
    return p.layout;
}
