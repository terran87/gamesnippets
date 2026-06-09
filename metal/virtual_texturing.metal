#include <metal_stdlib>
using namespace metal;

// Stream texture tiles by screen coverage
void sampleVirtual(float2 uv) {
    TileID t = pageTable[uvToPage(uv)];
    if (!t.resident) requestTile(t);  // <-- sparse virtual texture
    return sample(cache[t.slot], localUV(uv, t));
}
