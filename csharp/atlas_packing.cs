// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack(List<Texture>& texs) {
    ShelfPacker p(atlasSize);
    foreach (var t in texs) {
    p.insert(t);
}  // <-- bin packing
    return p.layout;
}
