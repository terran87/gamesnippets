#version 330 core

// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack(std::vector<Texture>& texs) {
    ShelfPacker p(atlasSize);
    for (auto& t : texs) {
    p.insert(t);
}  // <-- bin packing
    fragColor = vec4(p.layout, 1.0);
}
