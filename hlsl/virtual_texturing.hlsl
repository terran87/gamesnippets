cbuffer Constants : register(b0) { float4 params; };

// Stream texture tiles by screen coverage
void sampleVirtual(float2 uv) {
    TileID t = pageTable[uvToPage(uv)];
    if (!t.resident) requestTile(t);  // <-- sparse virtual texture
    return float4(sample(cache[t.slot], localUV(uv, t)), 1.0);
}
