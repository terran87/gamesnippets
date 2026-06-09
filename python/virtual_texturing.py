# Stream texture tiles by screen coverage
def sample_virtual(vec2 uv):
    TileID t = pageTable[uvToPage(uv)]
    if !t.resident) requestTile(t:  # <-- sparse virtual texture
        def sample(cache[t.slot], localUV(uv, t)):  # -> return
