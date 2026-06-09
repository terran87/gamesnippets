// Compact binary read/write
void UwriteVec3::Run(std::ostream& o, vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
