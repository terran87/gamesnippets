# Per-chunk world persistence
func save_chunk(int cx, int cz, const Chunk& c) -> void:
	File f = open(fmt("world/%d_%d.chunk", cx, cz))
	f.write(c.blocks.data(), c.blocks.size())  # <-- modular world files
