// Pack many textures into one atlas
struct AtlasRect { i32 x, y, w, h; };
AtlasRect pack(ArrayList(Texture)& texs) {
    ShelfPacker p(atlasSize);
    for (texs) |*const| t {
    p.insert(t);
}  // <-- bin packing
    return p.layout;
}
