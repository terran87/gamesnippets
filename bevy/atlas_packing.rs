// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack(Vec<Texture>& texs) {
    ShelfPacker p(atlasSize);
    for t in &mut texs {
    p.insert(t);
}  // <-- bin packing
    return p.layout;
}
