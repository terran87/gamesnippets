# Pack many textures into one atlas
class AtlasRect:
    def pack(std::vector<Texture>& texs):  # -> AtlasRect
        def p(atlasSize):  # -> ShelfPacker
            for t in texs:  # <-- bin packing
                return p.layout
