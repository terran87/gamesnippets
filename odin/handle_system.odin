// Safe indirect references (no dangling pointers)
using Handle = u32;
struct Slot { u32 gen; Mesh* ptr; };
Mesh* resolve(Handle h) {
    auto& s = slots[index(h)];
    if (s.gen != generation(h)) return nullptr;  // <-- generational handle
    return s.ptr;
}
