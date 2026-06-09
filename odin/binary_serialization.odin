// Compact binary read/write
writeVec3 :: proc(std::ostream& o, vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
