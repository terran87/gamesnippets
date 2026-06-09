cbuffer Constants : register(b0) { float4 params; };

// Compact binary read/write
void writeVec3(std::ostream& o, float3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
