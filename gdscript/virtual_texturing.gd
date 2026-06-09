# Stream texture tiles by screen coverage
func sample_virtual(vec2 uv) -> void:
	TileID t = pageTable[uvToPage(uv)]
	if (!t.resident) requestTile(t)  # <-- sparse virtual texture
	return sample(cache[t.slot], localUV(uv, t))
