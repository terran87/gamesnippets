#include <metal_stdlib>
using namespace metal;

// Compact binary read/write
void writeVec3(std::ostream& o, float3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
