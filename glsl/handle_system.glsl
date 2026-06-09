// Safe indirect references (no dangling pointers)
// CPU-side technique — pseudo-code in shader comment form
// using Handle = uint32_t;
// struct Slot { uint32_t gen; Mesh* ptr; };
// Mesh* resolve(Handle h) {
//     auto& s = slots[index(h)];
//     if (s.gen != generation(h)) return nullptr;  // <-- generational handle
//     return s.ptr;
// }