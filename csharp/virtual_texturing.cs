// Stream texture tiles by screen coverage
void sampleVirtual(Vector2 uv) {
    TileID t = pageTable[uvToPage(uv)];
    if (!t.resident) requestTile(t);  // <-- sparse virtual texture
    return sample(cache[t.slot], localUV(uv, t));
}
