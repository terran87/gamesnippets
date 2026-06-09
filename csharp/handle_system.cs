// Safe indirect references (no dangling pointers)
using Handle = uint;
struct Slot { uint gen; Mesh ptr; };
Mesh resolve(Handle h) {
    ref auto s = slots[index(h)];
    if (s.gen != generation(h)) return null;  // <-- generational handle
    return s.ptr;
}
