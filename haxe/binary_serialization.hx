// Compact binary read/write
function writeVec3(std::ostream& o, vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
