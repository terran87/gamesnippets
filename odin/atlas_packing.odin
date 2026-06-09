// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack([dynamic]Texture& texs) {
    ShelfPacker p(atlasSize);
    for &t in texs {
    p.insert(t);
}  // <-- bin packing
    return p.layout;
}
