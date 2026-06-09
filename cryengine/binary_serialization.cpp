// Compact binary read/write
void CwriteVec3::Execute(std::ostream& o, vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
