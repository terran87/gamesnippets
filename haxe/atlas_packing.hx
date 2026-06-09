// Pack many textures into one atlas
struct AtlasRect { Int x, y, w, h; };
AtlasRect pack(Array<Texture>& texs) {
    ShelfPacker p(atlasSize);
    for (t in texs) {
    p.insert(t);
}  // <-- bin packing
    return p.layout;
}
