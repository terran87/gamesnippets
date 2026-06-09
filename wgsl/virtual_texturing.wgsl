@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Stream texture tiles by screen coverage
void sampleVirtual(vec2<f32> uv) {
    TileID t = pageTable[uvToPage(uv)];
    if (!t.resident) requestTile(t);  // <-- sparse virtual texture
    return sample(cache[t.slot], localUV(uv, t));
}
