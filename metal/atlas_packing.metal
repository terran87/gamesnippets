#include <metal_stdlib>
using namespace metal;

// Pack many textures into one atlas
struct AtlasRect { int x, y, w, h; };
AtlasRect pack(std::vector<Texture>& texs) {
    ShelfPacker p(atlasSize);
    for (auto& t : texs) p.insert(t);  // <-- bin packing
    return p.layout;
}
