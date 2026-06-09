#version 330 core

// Stream texture tiles by screen coverage
void sampleVirtual(vec2 uv) {
    TileID t = pageTable[uvToPage(uv)];
    if (!t.resident) requestTile(t);  // <-- sparse virtual texture
    fragColor = vec4(sample(cache[t.slot], localUV(uv, t)), 1.0);
}
