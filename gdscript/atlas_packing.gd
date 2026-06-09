# Pack many textures into one atlas
class AtlasRect { int x, y, w, h; }:
	AtlasRect pack(std::vector<Texture>& texs)
	ShelfPacker p(atlasSize)
	for t in texs:  # <-- bin packing
		return p.layout
